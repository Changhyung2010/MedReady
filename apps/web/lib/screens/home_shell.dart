import 'package:flutter/material.dart';

import 'export/export_screen.dart';
import 'meds/med_list_screen.dart';
import 'safety/safety_screen.dart';
import 'schedule/schedule_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final screens = const [
      MedListScreen(),
      ScheduleScreen(),
      SafetyScreen(),
      ExportScreen(),
    ];

    return Scaffold(
      body: screens[_index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.medication), label: 'Meds'),
          NavigationDestination(icon: Icon(Icons.schedule), label: 'Schedule'),
          NavigationDestination(
            icon: Icon(Icons.warning_amber),
            label: 'Safety',
          ),
          NavigationDestination(icon: Icon(Icons.share), label: 'Export'),
        ],
      ),
    );
  }
}
