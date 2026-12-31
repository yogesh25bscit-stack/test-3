import 'package:breachly/app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('BREACHLY app displays animated splash screen', (tester) async {
    await tester.pumpWidget(const BreachlyApp());
    expect(find.text('BREACHLY'), findsOneWidget);
    expect(find.text('Monitor. Detect. Protect.'), findsOneWidget);
  });
}
