import 'package:dio/dio.dart';

import '../models/login_result_model.dart';

abstract class LoginRemoteDataSource {
  Future<LoginResultModel> login({
    required String email,
    required String password,
  });
}

class DioLoginRemoteDataSource implements LoginRemoteDataSource {
  DioLoginRemoteDataSource(this._dio);

  static const loginUrl = 'https://benaya.pam-tech.com/api/v1/auth/login';

  final Dio _dio;

  @override
  Future<LoginResultModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _dio.post<Map<String, dynamic>>(
      loginUrl,
      data: <String, dynamic>{'email': email, 'password': password},
    );

    final data = response.data;
    if (data == null) {
      throw const FormatException('Empty login response.');
    }

    return LoginResultModel.fromJson(data);
  }
}
