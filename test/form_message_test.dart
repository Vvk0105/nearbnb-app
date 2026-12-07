import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nearbnb_app/widgets/common.dart';

Widget _wrap(Widget child) => MaterialApp(home: Scaffold(body: child));

void main() {
  testWidgets('an error with a next step shows the step and runs it when tapped', (tester) async {
    var tapped = false;
    await tester.pumpWidget(_wrap(FormMessage(
      'No account found with this email. Check the spelling or create an account.',
      actionLabel: 'Create an account',
      onAction: () => tapped = true,
    )));
    expect(find.text('No account found with this email. Check the spelling or create an account.'), findsOneWidget);
    await tester.tap(find.text('Create an account'));
    expect(tapped, isTrue);
  });

  testWidgets('a plain error shows no button', (tester) async {
    await tester.pumpWidget(_wrap(const FormMessage('Something went wrong. Please try again.')));
    expect(find.byType(TextButton), findsNothing);
  });

  testWidgets('no message shows nothing', (tester) async {
    await tester.pumpWidget(_wrap(const FormMessage(null)));
    expect(find.byType(Text), findsNothing);
  });
}
