import 'package:breachly/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BREACHLY app renders dashboard screen', (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    expect(find.text('BREACHLY'), findsWidgets);
  });
}
