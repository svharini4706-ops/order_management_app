import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:order_management_app/main.dart';

void main() {
  testWidgets('App loads successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const OrderManagementApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.text('Products'), findsOneWidget);
  });
}