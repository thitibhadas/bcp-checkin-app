import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:bcp_app/main.dart';
import 'package:bcp_app/models/need_help_model.dart';
import 'package:bcp_app/models/safe_confirm_model.dart';

void main() {
  Widget buildApp() {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
            create: (_) => SafeConfirmModel(status: BCPStatus.isSafe)),
        ChangeNotifierProvider(create: (_) => NeedHelpModel()),
      ],
      child: const MyApp(),
    );
  }

  testWidgets('Home page shows the main menu', (WidgetTester tester) async {
    await tester.pumpWidget(buildApp());

    expect(find.text('BCP Demo Homepage'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('My BCP Check'), findsOneWidget);
  });

  testWidgets('Tapping Login opens the log-in page',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildApp());

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    expect(find.text('BCP Demo Log-in Page'), findsOneWidget);
    expect(find.byIcon(Icons.security), findsOneWidget);
  });

  testWidgets('Tapping Admin Dashboard opens the placeholder page',
      (WidgetTester tester) async {
    await tester.pumpWidget(buildApp());

    await tester.tap(find.text('Admin Dashboard'));
    await tester.pumpAndSettle();

    expect(find.text('Admin Dashboard ยังไม่เปิดใช้งาน'), findsOneWidget);
  });
}
