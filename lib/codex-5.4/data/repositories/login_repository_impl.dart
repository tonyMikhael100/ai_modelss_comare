import '../../domain/entities/login_session.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/login_remote_data_source.dart';
import '../models/login_request_model.dart';

class LoginRepositoryImpl implements LoginRepository {
  LoginRepositoryImpl({LoginRemoteDataSource? remoteDataSource})
    : _remoteDataSource = remoteDataSource ?? LoginRemoteDataSource();

  final LoginRemoteDataSource _remoteDataSource;

  @override
  Future<LoginSession> login({
    required String email,
    required String password,
  }) async {
    final response = await _remoteDataSource.login(
      LoginRequestModel(email: email, password: password),
    );
    return response.toEntity();
  }
}
