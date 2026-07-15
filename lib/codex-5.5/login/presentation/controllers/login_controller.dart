import 'package:flutter/foundation.dart';

import '../../data/repositories/dio_login_repository.dart';
import '../../domain/entities/login_result.dart';
import '../../domain/usecases/login_usecase.dart';

class LoginController extends ChangeNotifier {
  LoginController(this._loginUseCase);

  final LoginUseCase _loginUseCase;

  bool _isLoading = false;
  bool _rememberMe = true;
  bool _obscurePassword = true;
  String? _errorMessage;
  LoginResult? _loginResult;

  bool get isLoading => _isLoading;
  bool get rememberMe => _rememberMe;
  bool get obscurePassword => _obscurePassword;
  String? get errorMessage => _errorMessage;
  LoginResult? get loginResult => _loginResult;

  void toggleRememberMe(bool? value) {
    _rememberMe = value ?? false;
    notifyListeners();
  }

  void togglePasswordVisibility() {
    _obscurePassword = !_obscurePassword;
    notifyListeners();
  }

  Future<void> login({required String email, required String password}) async {
    _setLoading(true);
    _errorMessage = null;

    try {
      _loginResult = await _loginUseCase(email: email, password: password);
    } on LoginFailure catch (error) {
      _errorMessage = error.message;
    } catch (_) {
      _errorMessage = 'حدث خطأ غير متوقع. حاول مرة أخرى.';
    } finally {
      _setLoading(false);
    }
  }

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
}
