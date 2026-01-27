import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:store_app/app/view/app.dart';

void main() {
  
  testWidgets('shows loading indicator while Firebase initializes',
    (tester) async {
  await tester.pumpWidget(const App());

  expect(find.byType(CircularProgressIndicator), findsOneWidget);
});

}
