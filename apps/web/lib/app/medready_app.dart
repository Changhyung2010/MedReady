import 'package:flutter/material.dart';

import '../screens/home_shell.dart';
import 'app_state.dart';
import 'app_state_scope.dart';

class MedReadyApp extends StatefulWidget {
  const MedReadyApp({super.key});

  @override
  State<MedReadyApp> createState() => _MedReadyAppState();
}

class _MedReadyAppState extends State<MedReadyApp> {
  final MedReadyState _state = MedReadyState();

  late final Future<void> _initFuture = _state.init();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MedReady',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: FutureBuilder<void>(
        future: _initFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          }

          return AppStateScope(state: _state, child: const HomeShell());
        },
      ),
    );
  }
}
