import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rumidays/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Launch card opens today’s quote', (tester) async {
    SharedPreferences.setMockInitialValues(<String, Object>{});

    await tester.pumpWidget(const RumiDaysApp());

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).title,
      'RumiDays',
    );
    expect(find.byType(LaunchScreen), findsOneWidget);

    await tester.tap(find.text('The door is always open'));
    await tester.pumpAndSettle();

    expect(find.byType(TodayQuoteScreen), findsOneWidget);
  });
}
