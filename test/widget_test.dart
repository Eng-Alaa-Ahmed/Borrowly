import 'package:flutter_test/flutter_test.dart';

import 'package:borrowly/main.dart';

void main() {
  testWidgets('Borrowly app starts successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const BorrowlyApp());

    expect(find.text('Borrowly'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
  });
}