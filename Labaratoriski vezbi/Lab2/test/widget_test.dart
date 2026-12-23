import 'package:flutter_test/flutter_test.dart';

import 'package:helloworld/main.dart';

void main() {
  testWidgets('answers move through the questions and then start over',
      (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());
    expect(find.text('Select clothes type'), findsOneWidget);

    await tester.tap(find.text('Pants'));
    await tester.pump();
    expect(find.text('Select season'), findsOneWidget);

    await tester.tap(find.text('Winter'));
    await tester.pump();
    expect(find.text('Select style'), findsOneWidget);

    await tester.tap(find.text('Sporty'));
    await tester.pump();
    expect(find.text('Select clothes type'), findsOneWidget);
  });
}
