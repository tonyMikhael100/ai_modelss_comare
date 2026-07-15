import 'package:dio/dio.dart';

import '../../domain/entities/login_result.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/login_remote_data_source.dart';

class DioLoginRepository implements LoginRepository {
  const DioLoginRepository(this._remoteDataSource);

  final LoginRemoteDataSource _remoteDataSource;

  @override
  Future<LoginResult> login({
    required String email,
    required String password,
  }) async {
    try {
      return await _remoteDataSource.login(email: email, password: password);
    } on DioException catch (error) {
      final message = _readMessage(error.response?.data);
      throw LoginFailure(message ?? 'تعذر تسجيل الدخول. حاول مرة أخرى.');
    } on FormatException catch (error) {
      throw LoginFailure(error.message);
    }
  }

  String? _readMessage(Object? data) {
    if (data is Map<String, dynamic>) {
      return data['message'] as String?;
    }
    return null;
  }
}

class LoginFailure implements Exception {
  const LoginFailure(this.message);

  final String message;

  @override
  String toString() => message;
}
