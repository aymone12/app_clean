
import 'package:flutter_test/flutter_test.dart';
import 'package:clean_serve/main.dart';
import 'package:clean_serve/views/auth/login_screen.dart';

void main() {
  testWidgets('App starts with LoginScreen smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const CleanServeApp());

    // Verify that our app starts at the Login Screen.
    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
