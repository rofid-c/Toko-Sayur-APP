
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../core/constants/constants.dart';
import '../../core/routes/app_routes.dart';
import '../../core/utils/validators.dart';
import 'components/social_logins.dart';

class LoginOrSignUpPage extends StatefulWidget {
  const LoginOrSignUpPage({super.key});

  @override
  State<LoginOrSignUpPage> createState() => _LoginOrSignUpPageState();
}

class _LoginOrSignUpPageState extends State<LoginOrSignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();

  bool _isLoading = false;
  bool _isPasswordShown = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _nameController.dispose();
    super.dispose();
  }

  void _showErrorSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccessSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: Colors.green,
      ),
    );
  }

  Future<void> _signUp() async {
    if (!(_formKey.currentState?.validate() ?? false)) {
      return;
    }

    setState(() => _isLoading = true);

    try {
      final supabase = Supabase.instance.client;
      await supabase.auth.signUp(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
        data: {'full_name': _nameController.text.trim()},
      );

      if (mounted) {
        _showSuccessSnackbar("Sign up successful! Please check your email for verification.");
        Navigator.of(context).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
      }
    } on AuthException catch (e) {
      _showErrorSnackbar(e.message);
    } catch (e) {
      _showErrorSnackbar("An unexpected error occurred.");
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldWithBoxBackground,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(AppDefaults.padding),
                  child: Column(
                    children: [
                      Text(
                        'Welcome to our grocery shop',
                        style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: AppDefaults.padding),
                      Container(
                        margin: const EdgeInsets.all(AppDefaults.margin),
                        padding: const EdgeInsets.all(AppDefaults.padding),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          boxShadow: AppDefaults.boxShadow,
                          borderRadius: AppDefaults.borderRadius,
                        ),
                        child: AbsorbPointer(
                          absorbing: _isLoading,
                          child: Stack(
                            children: [
                              Form(
                                key: _formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.stretch,
                                  children: [
                                    const Text("Name"),
                                    const SizedBox(height: 8),
                                    TextFormField(
                                      controller: _nameController,
                                      validator: Validators.requiredWithFieldName('Name').call,
                                      textInputAction: TextInputAction.next,
                                    ),
                                    const SizedBox(height: AppDefaults.padding),
                                    
                                    const Text("Email"),
                                    const SizedBox(height: 8),
                                    TextFormField(
                                      controller: _emailController,
                                      keyboardType: TextInputType.emailAddress,
                                      validator: Validators.email.call,
                                      textInputAction: TextInputAction.next,
                                    ),
                                    const SizedBox(height: AppDefaults.padding),

                                    const Text("Password"),
                                    const SizedBox(height: 8),
                                    TextFormField(
                                      controller: _passwordController,
                                      validator: Validators.password.call,
                                      onFieldSubmitted: (_) => _signUp(),
                                      textInputAction: TextInputAction.done,
                                      obscureText: !_isPasswordShown,
                                      decoration: InputDecoration(
                                        suffixIcon: Material(
                                          color: Colors.transparent,
                                          child: IconButton(
                                            onPressed: () => setState(() => _isPasswordShown = !_isPasswordShown),
                                            icon: Icon(
                                              _isPasswordShown ? Icons.visibility_off : Icons.visibility,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: AppDefaults.padding * 1.5),

                                    ElevatedButton(
                                      onPressed: _signUp,
                                      child: const Text('Sign Up'),
                                    ),
                                    
                                    const SizedBox(height: AppDefaults.padding),
                                    const SocialLogins(), 
                                    const SizedBox(height: AppDefaults.padding),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        const Text("Already have an account?"),
                                        TextButton(
                                          onPressed: () => Navigator.pushNamed(context, AppRoutes.login),
                                          child: const Text("Log In"),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (_isLoading)
                                const Center(
                                  child: CircularProgressIndicator(),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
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
