import '../entities/login_session.dart';

abstract class LoginRepository {
  Future<LoginSession> login({required String email, required String password});
}
