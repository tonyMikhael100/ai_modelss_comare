import '../entities/login_session.dart';
import '../repositories/login_repository.dart';

class LoginUseCase {
  const LoginUseCase(this._repository);

  final LoginRepository _repository;

  Future<LoginSession> call({required String email, required String password}) {
    return _repository.login(email: email, password: password);
  }
}
