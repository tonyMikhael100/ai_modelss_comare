import '../../domain/entities/login_result.dart';
import 'login_user_model.dart';

class LoginResultModel extends LoginResult {
  const LoginResultModel({
    required super.message,
    required super.user,
    required super.token,
    required super.firebaseChatToken,
  });

  factory LoginResultModel.fromJson(Map<String, dynamic> json) {
    final body = json['body'] as Map<String, dynamic>? ?? {};
    final user = body['user'] as Map<String, dynamic>? ?? {};

    return LoginResultModel(
      message: json['message'] as String? ?? '',
      user: LoginUserModel.fromJson(user),
      token: body['token'] as String? ?? '',
      firebaseChatToken: body['firebase_chat_token'] as String? ?? '',
    );
  }
}
