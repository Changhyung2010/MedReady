// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:medready/app/medready_app.dart';

void main() {
  testWidgets('Shows bottom nav destinations', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});

    await tester.pumpWidget(const MedReadyApp());
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.text('Meds'), findsOneWidget);
    expect(find.text('Schedule'), findsOneWidget);
    expect(find.text('Safety'), findsOneWidget);
    expect(find.text('Export'), findsOneWidget);
  });
}
