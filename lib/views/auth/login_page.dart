
import 'package:flutter/material.dart';

import 'components/login_header.dart';
import 'components/login_page_form.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              LoginPageHeader(),
              LoginPageForm(),
            ],
          ),
        ),
      ),
    );
  }
}
