import 'package:ai_modelss_comare/codex-5.5/codex_55_app.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows the login page', (WidgetTester tester) async {
    await tester.pumpWidget(const Codex55App());

    expect(find.text('تسجيل دخول لحسابك'), findsOneWidget);
    expect(find.text('البريد الإلكتروني'), findsWidgets);
    expect(find.text('كلمة المرور'), findsWidgets);
  });
}
