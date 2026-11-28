import 'package:flutter_test/flutter_test.dart';
import 'package:shootflow/main.dart';

void main() {
  testWidgets('ShootFlow app test', (WidgetTester tester) async {
    await tester.pumpWidget(const ShootFlowApp());

    expect(find.text('ShootFlow'), findsOneWidget);
  });
}
