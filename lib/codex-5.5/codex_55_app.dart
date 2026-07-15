import 'package:flutter/material.dart';

import 'login/presentation/pages/login_page.dart';

class Codex55App extends StatelessWidget {
  const Codex55App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
    );
  }
}
