import 'package:flutter/material.dart';

class LoginBrandHeader extends StatelessWidget {
  const LoginBrandHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 92,
          child: Image.asset('assets/app_logo.png', fit: BoxFit.contain),
        ),
        const SizedBox(height: 10),
        const Text(
          'بناية',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Color(0xFFCCEB3D),
            fontSize: 34,
            fontWeight: FontWeight.w700,
            height: 1,
          ),
        ),
      ],
    );
  }
}
