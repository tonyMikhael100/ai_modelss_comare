import 'login_user.dart';

class LoginResult {
  const LoginResult({
    required this.message,
    required this.user,
    required this.token,
    required this.firebaseChatToken,
  });

  final String message;
  final LoginUser user;
  final String token;
  final String firebaseChatToken;
}
