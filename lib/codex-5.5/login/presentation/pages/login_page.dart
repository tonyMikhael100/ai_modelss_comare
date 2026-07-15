import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../data/datasources/login_remote_data_source.dart';
import '../../data/repositories/dio_login_repository.dart';
import '../../domain/usecases/login_usecase.dart';
import '../controllers/login_controller.dart';
import '../widgets/login_text_field.dart';
import '../widgets/social_login_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({this.controller, super.key});

  final LoginController? controller;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  static const _brandColor = Color(0xFF005747);
  static const _accentColor = Color(0xFFB9DE55);

  late final LoginController _controller;
  late final bool _ownsController;
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'ahmedmorad@gmail.com');
  final _passwordController = TextEditingController(text: 'shopx@3333');

  @override
  void initState() {
    super.initState();
    _ownsController = widget.controller == null;
    _controller = widget.controller ?? _buildController();
    _controller.addListener(_onControllerChanged);
  }

  LoginController _buildController() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: const {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );
    final dataSource = DioLoginRemoteDataSource(dio);
    final repository = DioLoginRepository(dataSource);
    return LoginController(LoginUseCase(repository));
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    if (_ownsController) {
      _controller.dispose();
    }
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (!mounted) {
      return;
    }

    final errorMessage = _controller.errorMessage;
    final loginResult = _controller.loginResult;

    if (errorMessage != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(errorMessage), backgroundColor: Colors.red),
      );
    } else if (loginResult != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(loginResult.message),
          backgroundColor: _brandColor,
        ),
      );
    }
    setState(() {});
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _controller.isLoading) {
      return;
    }

    await _controller.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: _brandColor,
        body: SafeArea(
          bottom: false,
          child: Column(
            children: [
              const SizedBox(height: 18),
              Image.asset(
                'assets/app_logo.png',
                height: 112,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(30, 51, 30, 20),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(55),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _Header(onSkip: () {}),
                          const SizedBox(height: 31),
                          _FieldLabel('البريد الإلكتروني'),
                          const SizedBox(height: 9),
                          LoginTextField(
                            controller: _emailController,
                            hintText: 'البريد الإلكتروني',
                            icon: Icons.mail_outline_rounded,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          const SizedBox(height: 27),
                          _FieldLabel('كلمة المرور'),
                          const SizedBox(height: 9),
                          LoginTextField(
                            controller: _passwordController,
                            hintText: 'كلمة المرور',
                            icon: Icons.lock_outline_rounded,
                            obscureText: _controller.obscurePassword,
                            suffixIcon: IconButton(
                              onPressed: _controller.togglePasswordVisibility,
                              icon: Icon(
                                _controller.obscurePassword
                                    ? Icons.visibility_off_outlined
                                    : Icons.visibility_outlined,
                                color: Colors.black,
                                size: 30,
                              ),
                            ),
                          ),
                          const SizedBox(height: 23),
                          _LoginOptions(
                            rememberMe: _controller.rememberMe,
                            onRememberChanged: _controller.toggleRememberMe,
                            onForgotPassword: () {},
                          ),
                          const SizedBox(height: 34),
                          _LoginButton(
                            isLoading: _controller.isLoading,
                            onPressed: _submit,
                          ),
                          const SizedBox(height: 61),
                          const _SocialDivider(),
                          const SizedBox(height: 33),
                          Row(
                            children: [
                              SocialLoginButton(
                                onPressed: () {},
                                child: const Text(
                                  'f',
                                  style: TextStyle(
                                    color: Color(0xFF199AE9),
                                    fontSize: 43,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 26),
                              SocialLoginButton(
                                onPressed: () {},
                                child: const Text(
                                  'G',
                                  style: TextStyle(
                                    color: Color(0xFF4285F4),
                                    fontSize: 36,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 26),
                              SocialLoginButton(
                                onPressed: () {},
                                child: const Icon(
                                  Icons.apple,
                                  color: Colors.black,
                                  size: 45,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 41),
                          const _SignUpPrompt(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.onSkip});

  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'تسجيل دخول لحسابك',
            style: TextStyle(
              color: Colors.black,
              fontSize: 31,
              fontWeight: FontWeight.w800,
              height: 1.1,
            ),
          ),
        ),
        TextButton(
          onPressed: onSkip,
          style: TextButton.styleFrom(
            foregroundColor: _LoginPageState._brandColor,
            textStyle: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w800,
              decoration: TextDecoration.underline,
            ),
          ),
          child: const Text('تخطي الآن'),
        ),
      ],
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.right,
      style: const TextStyle(
        color: Color(0xFF5D5D5D),
        fontSize: 17,
        fontWeight: FontWeight.w800,
      ),
    );
  }
}

class _LoginOptions extends StatelessWidget {
  const _LoginOptions({
    required this.rememberMe,
    required this.onRememberChanged,
    required this.onForgotPassword,
  });

  final bool rememberMe;
  final ValueChanged<bool?> onRememberChanged;
  final VoidCallback onForgotPassword;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Checkbox(
          value: rememberMe,
          onChanged: onRememberChanged,
          activeColor: _LoginPageState._accentColor,
          checkColor: _LoginPageState._brandColor,
          side: const BorderSide(
            color: _LoginPageState._brandColor,
            width: 2.5,
          ),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
        ),
        const Text(
          'تذكر تسجيل الدخول',
          style: TextStyle(
            color: Colors.black,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        const Spacer(),
        TextButton(
          onPressed: onForgotPassword,
          style: TextButton.styleFrom(
            foregroundColor: _LoginPageState._brandColor,
            padding: EdgeInsets.zero,
            textStyle: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w800,
              decoration: TextDecoration.underline,
            ),
          ),
          child: const Text('هل نسيت كلمة المرور؟'),
        ),
      ],
    );
  }
}

class _LoginButton extends StatelessWidget {
  const _LoginButton({required this.isLoading, required this.onPressed});

  final bool isLoading;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 77,
      child: ElevatedButton.icon(
        onPressed: isLoading ? null : onPressed,
        icon: isLoading
            ? const SizedBox(
                height: 23,
                width: 23,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: Colors.white,
                ),
              )
            : const Icon(
                Icons.login_rounded,
                color: _LoginPageState._accentColor,
                size: 31,
              ),
        label: Text(isLoading ? 'جاري تسجيل الدخول' : 'تسجيل دخول'),
        style: ElevatedButton.styleFrom(
          backgroundColor: _LoginPageState._brandColor,
          foregroundColor: Colors.white,
          disabledBackgroundColor: _LoginPageState._brandColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          textStyle: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}

class _SocialDivider extends StatelessWidget {
  const _SocialDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(child: Divider(color: Color(0xFFEDEDED), thickness: 1)),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 10),
          child: Text(
            'أو المتابعة باستخدام',
            style: TextStyle(
              color: Color(0xFF8A8A8A),
              fontSize: 21,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        Expanded(child: Divider(color: Color(0xFFEDEDED), thickness: 1)),
      ],
    );
  }
}

class _SignUpPrompt extends StatelessWidget {
  const _SignUpPrompt();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'ليس لديك حساب؟ ',
          style: TextStyle(
            color: Colors.black,
            fontSize: 21,
            fontWeight: FontWeight.w500,
          ),
        ),
        TextButton(
          onPressed: () {},
          style: TextButton.styleFrom(
            foregroundColor: _LoginPageState._brandColor,
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            textStyle: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.w900,
              decoration: TextDecoration.underline,
            ),
          ),
          child: const Text('سجل الآن'),
        ),
      ],
    );
  }
}
