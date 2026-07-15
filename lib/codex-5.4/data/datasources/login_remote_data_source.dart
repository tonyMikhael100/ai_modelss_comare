import 'package:dio/dio.dart';

import '../../core/login_api_config.dart';
import '../models/login_request_model.dart';
import '../models/login_response_model.dart';

class LoginRemoteDataSource {
  LoginRemoteDataSource({Dio? dio})
    : _dio =
          dio ??
          Dio(
            BaseOptions(
              baseUrl: LoginApiConfig.baseUrl,
              connectTimeout: const Duration(seconds: 20),
              receiveTimeout: const Duration(seconds: 20),
              headers: const <String, Object>{
                'Accept': 'application/json',
                'Content-Type': 'application/json',
              },
            ),
          );

  final Dio _dio;

  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final response = await _dio.post<dynamic>(
      LoginApiConfig.loginPath,
      data: request.toJson(),
    );

    final data = (response.data as Map?)?.cast<String, dynamic>();
    if (data == null) {
      throw const LoginRemoteException('Invalid login response.');
    }

    return LoginResponseModel.fromJson(data);
  }
}

class LoginRemoteException implements Exception {
  const LoginRemoteException(this.message);

  final String message;

  @override
  String toString() => 'LoginRemoteException: $message';
}
