
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/constants/constants.dart';
import '../../../core/routes/app_routes.dart';
import '../../../core/utils/validators.dart';
import 'already_have_accout.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _otpController = TextEditingController();

  // For mobile
  String? _verificationId;
  // For web
  ConfirmationResult? _confirmationResult;

  bool _isLoading = false;
  bool _otpSent = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _showErrorSnackbar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  Future<void> _sendOTP() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final String phoneNumber = '+62${_phoneController.text}';

    try {
      if (kIsWeb) {
        // For Web: Firebase handles reCAPTCHA automatically and invisibly.
        // This is the correct, stable, and error-free implementation.
        final confirmationResult = await FirebaseAuth.instance.signInWithPhoneNumber(phoneNumber);
        
        setState(() {
          _confirmationResult = confirmationResult;
          _otpSent = true;
          _isLoading = false;
        });
      } else {
        // For Mobile
        await FirebaseAuth.instance.verifyPhoneNumber(
          phoneNumber: phoneNumber,
          verificationCompleted: (PhoneAuthCredential credential) async {
            await FirebaseAuth.instance.signInWithCredential(credential);
            if(mounted) {
                 setState(() => _isLoading = false);
                 Navigator.of(context).pushReplacementNamed(AppRoutes.entryPoint);
            }
          },
          verificationFailed: (FirebaseAuthException e) {
             if(mounted) {
                setState(() => _isLoading = false);
                _showErrorSnackbar(e.message ?? 'Verification failed.');
             }
          },
          codeSent: (String verificationId, int? resendToken) {
            setState(() {
              _verificationId = verificationId;
              _otpSent = true;
              _isLoading = false;
            });
          },
          codeAutoRetrievalTimeout: (String verificationId) {
             if (mounted) {
                _verificationId = verificationId; // Store it for later use if needed
             }
          },
          timeout: const Duration(seconds: 60),
        );
      }
    } catch (e) {
        if(mounted) {
            setState(() => _isLoading = false);
            _showErrorSnackbar(e.toString());
        }
    }
  }

  Future<void> _verifyOTP() async {
    if (_otpController.text.isEmpty) {
      _showErrorSnackbar('Please enter the OTP.');
      return;
    }

    setState(() => _isLoading = true);

    try {
      UserCredential userCredential;
      if (kIsWeb) {
        // For Web
        if (_confirmationResult == null) {
          throw Exception('Something went wrong. Please try sending OTP again.');
        }
        userCredential = await _confirmationResult!.confirm(_otpController.text);
      } else {
        // For Mobile
        if (_verificationId == null) {
           throw Exception('Something went wrong. Please try sending OTP again.');
        }
        final credential = PhoneAuthProvider.credential(
          verificationId: _verificationId!,
          smsCode: _otpController.text,
        );
        userCredential = await FirebaseAuth.instance.signInWithCredential(credential);
      }

      // If we reach here, sign in is successful
      if (mounted) {
        setState(() => _isLoading = false);
        Navigator.of(context).pushReplacementNamed(AppRoutes.entryPoint);
      }

    } on FirebaseAuthException catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        _showErrorSnackbar(e.message ?? 'Sign up failed. Please check the OTP.');
      }
    } catch (e) {
         if (mounted) {
            setState(() => _isLoading = false);
            _showErrorSnackbar(e.toString());
        }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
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
                    validator: Validators.requiredWithFieldName('Name').call,
                    textInputAction: TextInputAction.next,
                    enabled: !_otpSent,
                  ),
                  const SizedBox(height: AppDefaults.padding),
                  const Text("Phone Number"),
                  const SizedBox(height: 8),
                  TextFormField(
                    controller: _phoneController,
                    textInputAction: TextInputAction.next,
                    validator: Validators.required.call,
                    keyboardType: TextInputType.phone,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: const InputDecoration(prefixText: '+62 '),
                    enabled: !_otpSent,
                  ),
                  const SizedBox(height: AppDefaults.padding),
                  if (_otpSent)
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text("OTP"),
                        const SizedBox(height: 8),
                        TextFormField(
                          controller: _otpController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                          validator: Validators.required.call,
                          decoration: const InputDecoration(labelText: 'Enter 6-digit OTP'),
                        ),
                        const SizedBox(height: AppDefaults.padding),
                        ElevatedButton(
                          onPressed: _verifyOTP,
                          child: const Text('Verify & Sign Up'),
                        ),
                      ],
                    )
                  else
                    ElevatedButton(
                      onPressed: _sendOTP,
                      child: const Text('Send OTP'),
                    ),
                  const SizedBox(height: AppDefaults.padding),
                  const AlreadyHaveAnAccount(),
                  const SizedBox(height: AppDefaults.padding),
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
    );
  }
}
