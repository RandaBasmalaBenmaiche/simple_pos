// Regression test: entering the PIN used to crash the next screen, because
// the dialog's text controller was disposed while the dialog was still
// animating closed ("A TextEditingController was used after being
// disposed", followed by "_dependents.isEmpty is not true").

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:simple_pos/components/pin_dialog.dart';

void main() {
  Future<bool?> openAndSubmit(WidgetTester tester, String pin) async {
    bool? result;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) => ElevatedButton(
            onPressed: () async => result = await showPinDialog(context),
            child: const Text('open'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), pin);
    await tester.tap(find.text('دخول'));
    await tester.pumpAndSettle();
    return result;
  }

  testWidgets('the correct PIN closes the dialog cleanly and returns true', (tester) async {
    expect(await openAndSubmit(tester, '18071970'), isTrue);
    expect(tester.takeException(), isNull);
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('a wrong PIN keeps the dialog open', (tester) async {
    expect(await openAndSubmit(tester, '0000'), isNull);
    expect(find.byType(AlertDialog), findsOneWidget);
    expect(find.text('كلمة المرور غير صحيحة'), findsOneWidget);

    await tester.tap(find.text('إلغاء'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
