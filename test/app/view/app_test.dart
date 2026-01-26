import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:store_app/app/app.dart';
import 'package:store_app/pages/login_page.dart';

void main() {
  testWidgets('shows loading indicator while Firebase is initializes',
      (tester) async {
    await tester.pumpWidget(const App());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
     expect(find.byType(LoginPage), findsOneWidget);
  });
}
