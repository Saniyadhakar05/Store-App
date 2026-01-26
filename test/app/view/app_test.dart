import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:store_app/counter/view/counter_page.dart';

void main() {
  testWidgets('renders CounterPage', (tester) async {
  await tester.pumpWidget(
    const MaterialApp(
      home: CounterPage(), // render CounterPage directly
    ),
  );
  expect(find.byType(CounterPage), findsOneWidget);
  expect(find.byType(CounterView), findsOneWidget);

  }
  );
}
