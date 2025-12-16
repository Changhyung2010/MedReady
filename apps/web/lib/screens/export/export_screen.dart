import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/app_state_scope.dart';

class ExportScreen extends StatelessWidget {
  const ExportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final summary = state.exportSummaryText();

    return Scaffold(
      appBar: AppBar(title: const Text('MedReady — Export')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: SingleChildScrollView(child: SelectableText(summary)),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: summary));
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Copied summary to clipboard')),
                );
              },
              icon: const Icon(Icons.copy),
              label: const Text('Copy to clipboard'),
            ),
          ],
        ),
      ),
    );
  }
}
