import 'package:flutter_test/flutter_test.dart';
import 'package:skin_disease/main.dart';
import 'package:skin_disease/screens/login.dart';

void main() {
  testWidgets('Skip opens login from the welcome screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });
}
