
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/constants/constants.dart';

class SocialLogins extends StatefulWidget {
  const SocialLogins({super.key});

  @override
  State<SocialLogins> createState() => _SocialLoginsState();
}

class _SocialLoginsState extends State<SocialLogins> {
  bool _isLoading = false;

  void _showErrorSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
    );
  }

  // NAMA CLASS DIPERBAIKI: Menggunakan 'OAuthProvider' yang benar
  Future<void> _signInWithOAuth(OAuthProvider provider) async {
    if (_isLoading) return;
    setState(() => _isLoading = true);

    try {
      final supabaseClient = Supabase.instance.client;
      
      final redirectTo = kIsWeb
          ? 'http://localhost:3000'
          : 'com.example.project://login-callback/';

      await supabaseClient.auth.signInWithOAuth(
        provider,
        redirectTo: redirectTo,
      );

    } catch (e) {
      _showErrorSnackbar("Gagal masuk dengan ${provider.name}. Silakan coba lagi.");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AbsorbPointer(
      absorbing: _isLoading,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppDefaults.padding),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Tombol Google
                Expanded(
                  child: OutlinedButton(
                    // NAMA CLASS DIPERBAIKI: Menggunakan 'OAuthProvider.google'
                    onPressed: () => _signInWithOAuth(OAuthProvider.google),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDefaults.padding,
                        vertical: AppDefaults.padding,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppIcons.googleIconRounded, width: 24),
                        const SizedBox(width: 8),
                        Text(
                          'Google',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: Colors.red,
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: AppDefaults.margin),

                // Tombol Facebook
                Expanded(
                  child: OutlinedButton(
                    // NAMA CLASS DIPERBAIKI: Menggunakan 'OAuthProvider.facebook'
                    onPressed: () => _signInWithOAuth(OAuthProvider.facebook),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFF1877F2)), // Biru Facebook
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppDefaults.padding,
                        vertical: AppDefaults.padding,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppIcons.facebookIcon, width: 24, color: const Color(0xFF1877F2)),
                        const SizedBox(width: 8),
                        Text(
                          'Facebook',
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                color: const Color(0xFF1877F2),
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_isLoading)
            const CircularProgressIndicator(),
        ],
      ),
    );
  }
}
