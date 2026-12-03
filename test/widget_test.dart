import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_first_cicd_app/main.dart';

void main() {
  setUpAll(() {
    HttpOverrides.global = null;
  });

  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Chats'), findsOneWidget);
  });
}
