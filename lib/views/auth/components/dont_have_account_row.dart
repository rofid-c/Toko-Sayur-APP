import 'package:flutter/material.dart';

import '../../../core/routes/app_routes.dart';

class DontHaveAccountRow extends StatelessWidget {
  const DontHaveAccountRow({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Don\'t Have Account?'),
        TextButton(
          // NAVIGASI DIPERBAIKI: Mengarah ke halaman pendaftaran terpadu
          onPressed: () => Navigator.pushNamed(context, AppRoutes.loginOrSignup),
          child: const Text('Sign Up'),
        ),
      ],
    );
  }
}
