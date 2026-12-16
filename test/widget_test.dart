import 'package:flutter_test/flutter_test.dart';
import 'package:sanjay_my_goat/main.dart' as app;

void main() {
  testWidgets('Profile page shows its title', (tester) async {
    app.main();
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
  });
}