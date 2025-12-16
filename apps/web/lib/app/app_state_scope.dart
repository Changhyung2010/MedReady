import 'package:flutter/widgets.dart';

import 'app_state.dart';

class AppStateScope extends InheritedNotifier<MedReadyState> {
  const AppStateScope({
    required MedReadyState state,
    required super.child,
    super.key,
  }) : super(notifier: state);

  static MedReadyState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'AppStateScope not found in widget tree');
    return scope!.notifier!;
  }
}
