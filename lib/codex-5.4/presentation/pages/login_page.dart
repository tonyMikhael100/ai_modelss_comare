import 'package:flutter/material.dart';

import '../../data/repositories/login_repository_impl.dart';
import '../../domain/entities/login_session.dart';
import '../../domain/usecases/login_usecase.dart';
import '../widgets/login_brand_header.dart';
import '../widgets/social_auth_button.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({
    super.key,
    this.loginUseCase,
    this.onLoginSuccess,
    this.onSkipNow,
    this.onForgotPassword,
    this.onSignUp,
    this.onFacebookTap,
    this.onGoogleTap,
    this.onAppleTap,
  });

  final LoginUseCase? loginUseCase;
  final ValueChanged<LoginSession>? onLoginSuccess;
  final VoidCallback? onSkipNow;
  final VoidCallback? onForgotPassword;
  final VoidCallback? onSignUp;
  final VoidCallback? onFacebookTap;
  final VoidCallback? onGoogleTap;
  final VoidCallback? onAppleTap;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'ahmedmorad@gmail.com');
  final _passwordController = TextEditingController(text: 'shopx@3333');

  late final LoginUseCase _loginUseCase;
  bool _rememberMe = true;
  bool _isPasswordHidden = true;
  bool _isLoading = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _loginUseCase = widget.loginUseCase ?? LoginUseCase(LoginRepositoryImpl());
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      _isLoading = true;
      _errorText = null;
    });

    try {
      final session = await _loginUseCase(
        email: _emailController.text.trim(),
        password: _passwordController.text,
      );
      if (!mounted) return;

      widget.onLoginSuccess?.call(session);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            session.message.isEmpty
                ? 'تم تسجيل الدخول بنجاح.'
                : session.message,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _errorText =
            'تعذر تسجيل الدخول. تحقق من البريد الإلكتروني وكلمة المرور.';
      });
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('تعذر تسجيل الدخول الآن.')));
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: const Color(0xFF0B5A52),
        body: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Color(0xFF0A5E54), Color(0xFF0C4C46)],
            ),
          ),
          child: SafeArea(
            child: Column(
              children: [
                const SizedBox(height: 8),
                const LoginBrandHeader(),
                const SizedBox(height: 12),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFFF7F6F4),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(36),
                        topRight: Radius.circular(36),
                      ),
                    ),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerLeft,
                                    child: TextButton(
                                      onPressed: widget.onSkipNow ?? () {},
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        foregroundColor: const Color(
                                          0xFF0F5E56,
                                        ),
                                      ),
                                      child: const Text(
                                        'تخطي الآن',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.w700,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  flex: 2,
                                  child: Text(
                                    'تسجيل دخول لحسابك',
                                    textAlign: TextAlign.right,
                                    style: TextStyle(
                                      fontSize: 28,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF111111),
                                      height: 1.1,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 30),
                            _FieldLabel(text: 'البريد الإلكتروني'),
                            const SizedBox(height: 8),
                            _LoginTextField(
                              controller: _emailController,
                              hintText: 'البريد الإلكتروني',
                              keyboardType: TextInputType.emailAddress,
                              prefixIcon: Icons.email_outlined,
                              validator: (value) {
                                final text = value?.trim() ?? '';
                                if (text.isEmpty) {
                                  return 'أدخل البريد الإلكتروني';
                                }
                                if (!text.contains('@')) {
                                  return 'أدخل بريدًا إلكترونيًا صحيحًا';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 18),
                            _FieldLabel(text: 'كلمة المرور'),
                            const SizedBox(height: 8),
                            _LoginTextField(
                              controller: _passwordController,
                              hintText: 'كلمة المرور',
                              obscureText: _isPasswordHidden,
                              prefixIcon: Icons.lock_outline_rounded,
                              suffixIcon: IconButton(
                                onPressed: () {
                                  setState(() {
                                    _isPasswordHidden = !_isPasswordHidden;
                                  });
                                },
                                icon: Icon(
                                  _isPasswordHidden
                                      ? Icons.visibility_off_outlined
                                      : Icons.visibility_outlined,
                                  color: const Color(0xFF1E1E1E),
                                ),
                              ),
                              validator: (value) {
                                if ((value ?? '').isEmpty) {
                                  return 'أدخل كلمة المرور';
                                }
                                if ((value ?? '').length < 6) {
                                  return 'كلمة المرور قصيرة جدًا';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 14),
                            if (_errorText != null) ...[
                              Text(
                                _errorText!,
                                textAlign: TextAlign.right,
                                style: const TextStyle(
                                  color: Color(0xFFC0392B),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 10),
                            ],
                            Row(
                              children: [
                                Expanded(
                                  child: Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton.icon(
                                      onPressed:
                                          widget.onForgotPassword ?? () {},
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                        foregroundColor: const Color(
                                          0xFF0F5E56,
                                        ),
                                      ),
                                      icon: const Icon(
                                        Icons.lock_reset_rounded,
                                        size: 20,
                                      ),
                                      label: const Text(
                                        'هل نسيت كلمة المرور؟',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text(
                                      'تذكر تسجيل الدخول',
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                        color: Color(0xFF101010),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Transform.scale(
                                      scale: 1.05,
                                      child: Checkbox(
                                        value: _rememberMe,
                                        onChanged: (value) {
                                          setState(() {
                                            _rememberMe = value ?? false;
                                          });
                                        },
                                        activeColor: const Color(0xFF0F5E56),
                                        side: const BorderSide(
                                          color: Color(0xFF0F5E56),
                                          width: 1.8,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 18),
                            SizedBox(
                              height: 58,
                              child: ElevatedButton.icon(
                                onPressed: _isLoading ? null : _submit,
                                icon: _isLoading
                                    ? const SizedBox(
                                        width: 18,
                                        height: 18,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2.2,
                                          color: Color(0xFFCCEB3D),
                                        ),
                                      )
                                    : const Icon(
                                        Icons.login_rounded,
                                        color: Color(0xFFCCEB3D),
                                      ),
                                label: Text(
                                  _isLoading
                                      ? 'جاري تسجيل الدخول...'
                                      : 'تسجيل دخول',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0F5E56),
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  elevation: 0,
                                ),
                              ),
                            ),
                            const SizedBox(height: 38),
                            const _DividerWithText(
                              text: 'أو المتابعة باستخدام',
                            ),
                            const SizedBox(height: 26),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SocialAuthButton(
                                  label: 'Facebook',
                                  backgroundColor: Colors.white,
                                  borderColor: const Color(0xFFE8E8E8),
                                  foregroundColor: const Color(0xFF1877F2),
                                  icon: const Icon(Icons.facebook),
                                  onPressed: widget.onFacebookTap ?? () {},
                                ),
                                SocialAuthButton(
                                  label: 'Google',
                                  backgroundColor: Colors.white,
                                  borderColor: const Color(0xFFE8E8E8),
                                  foregroundColor: const Color(0xFFDB4437),
                                  icon: const _GoogleMark(),
                                  onPressed: widget.onGoogleTap ?? () {},
                                ),
                                SocialAuthButton(
                                  label: 'Apple',
                                  backgroundColor: Colors.white,
                                  borderColor: const Color(0xFFE8E8E8),
                                  foregroundColor: Colors.black,
                                  icon: const Icon(Icons.apple),
                                  onPressed: widget.onAppleTap ?? () {},
                                ),
                              ],
                            ),
                            const SizedBox(height: 26),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                TextButton(
                                  onPressed: widget.onSignUp ?? () {},
                                  style: TextButton.styleFrom(
                                    foregroundColor: const Color(0xFF0F5E56),
                                    padding: EdgeInsets.zero,
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                  child: const Text(
                                    'سجّل الآن',
                                    style: TextStyle(
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ),
                                const Text(
                                  'ليس لديك حساب؟ ',
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: Color(0xFF101010),
                                  ),
                                ),
                              ],
                            ),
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
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.right,
      style: const TextStyle(
        color: Color(0xFF6A6A6A),
        fontSize: 17,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _LoginTextField extends StatelessWidget {
  const _LoginTextField({
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,
    this.keyboardType,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final String? Function(String?)? validator;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      obscureText: obscureText,
      textAlign: TextAlign.right,
      validator: validator,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Color(0xFF888888), fontSize: 16),
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE5E5E5), width: 1.2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE5E5E5), width: 1.2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFF2D8FEA), width: 2.2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFC0392B), width: 1.2),
        ),
        prefixIcon: Icon(prefixIcon, color: const Color(0xFF1C1C1C)),
        suffixIcon: suffixIcon,
      ),
    );
  }
}

class _DividerWithText extends StatelessWidget {
  const _DividerWithText({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: Color(0xFFE2E2E2), thickness: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            text,
            style: const TextStyle(
              color: Color(0xFF8A8A8A),
              fontSize: 16,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        const Expanded(child: Divider(color: Color(0xFFE2E2E2), thickness: 1)),
      ],
    );
  }
}

class _GoogleMark extends StatelessWidget {
  const _GoogleMark();

  @override
  Widget build(BuildContext context) {
    return const Text(
      'G',
      style: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.w800,
        color: Color(0xFF4285F4),
        height: 1,
      ),
    );
  }
}
