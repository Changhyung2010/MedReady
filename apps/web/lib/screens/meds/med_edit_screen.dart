import 'package:flutter/material.dart';

import '../../models/medication.dart';

class MedEditScreen extends StatefulWidget {
  const MedEditScreen({this.existing, super.key});

  final Medication? existing;

  @override
  State<MedEditScreen> createState() => _MedEditScreenState();
}

class _MedEditScreenState extends State<MedEditScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController = TextEditingController(
    text: widget.existing?.name ?? '',
  );
  late final TextEditingController _doseController = TextEditingController(
    text: widget.existing?.dose ?? '',
  );
  late final TextEditingController _notesController = TextEditingController(
    text: widget.existing?.notes ?? '',
  );

  late int _timesPerDay = widget.existing?.timesPerDay ?? 1;

  @override
  void dispose() {
    _nameController.dispose();
    _doseController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.existing != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Edit medication' : 'Add medication'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Medication name',
                  hintText: 'e.g., Metformin',
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Required';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _doseController,
                decoration: const InputDecoration(
                  labelText: 'Dose',
                  hintText: 'e.g., 500mg',
                ),
                validator: (v) {
                  if (v == null || v.trim().isEmpty) return 'Required';
                  return null;
                },
              ),
              const SizedBox(height: 12),
              DropdownButtonFormField<int>(
                initialValue: _timesPerDay,
                decoration: const InputDecoration(labelText: 'Times per day'),
                items: const [1, 2, 3, 4]
                    .map((n) {
                      return DropdownMenuItem(value: n, child: Text('$n'));
                    })
                    .toList(growable: false),
                onChanged: (v) => setState(() => _timesPerDay = v ?? 1),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _notesController,
                decoration: const InputDecoration(
                  labelText: 'Notes (optional)',
                  hintText: 'e.g., take with food',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () {
                  if (!(_formKey.currentState?.validate() ?? false)) return;

                  final id = widget.existing?.id ?? newMedicationId();
                  final med = Medication(
                    id: id,
                    name: _nameController.text.trim(),
                    dose: _doseController.text.trim(),
                    timesPerDay: _timesPerDay,
                    notes: _notesController.text,
                  );

                  Navigator.of(context).pop(med);
                },
                child: Text(isEdit ? 'Save' : 'Add'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
