import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nearbnb_app/widgets/common.dart';

/// A button that opens the confirm popup and remembers the answer.
Future<List<bool>> _open(WidgetTester tester) async {
  final answers = <bool>[];
  await tester.pumpWidget(MaterialApp(
    home: Scaffold(
      body: Builder(
        builder: (context) => TextButton(
          onPressed: () async => answers.add(await confirmDialog(context,
              title: 'Sign out?', message: 'You will need to sign in again to see your trips and book.', action: 'Sign out')),
          child: const Text('open'),
        ),
      ),
    ),
  ));
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
  return answers;
}

void main() {
  testWidgets('signing out asks first and goes ahead only on "Sign out"', (tester) async {
    final answers = await _open(tester);
    expect(find.text('Sign out?'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Sign out'));
    await tester.pumpAndSettle();
    expect(answers, [true]);
  });

  testWidgets('"Cancel" keeps the person signed in', (tester) async {
    final answers = await _open(tester);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(answers, [false]);
    expect(find.text('Sign out?'), findsNothing);
  });

  testWidgets('tapping outside the popup also keeps the person signed in', (tester) async {
    final answers = await _open(tester);
    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();
    expect(answers, [false]);
  });
}
