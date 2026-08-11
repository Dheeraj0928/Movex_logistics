import 'package:flutter/material.dart';
import '../theme.dart';
import '../widgets/primary_button.dart';
import '../widgets/primary_text_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _mobileController = TextEditingController();
  bool _agreeToTerms = false;

  @override
  void dispose() {
    _mobileController.dispose();
    super.dispose();
  }

  void _handleSignUp() {
    if (_agreeToTerms && _mobileController.text.isNotEmpty) {
      Navigator.pushNamed(context, '/otp', arguments: _mobileController.text);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              // Logo
              Image.asset(
                'assets/logo.png',
                height: 80,
                errorBuilder: (context, error, stackTrace) {
                  return const Column(
                    children: [
                      Text(
                        'BhartmoveX',
                        style: TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.bold,
                          color: AppTheme.primaryYellow,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'LOGISTICS',
                        style: TextStyle(
                          fontSize: 16,
                          color: AppTheme.primaryYellow,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 40),
              // Sign Up Title
              const Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryYellow,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Please enter your Mobile No to Sign Up.',
                style: TextStyle(
                  fontSize: 14,
                  color: AppTheme.white,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),
              // Mobile Number Field
              PrimaryTextField(
                hintText: 'Mobile No',
                prefixIcon: Icons.phone,
                keyboardType: TextInputType.phone,
                controller: _mobileController,
                suffixIcon: const Icon(
                  Icons.visibility_outlined,
                  color: AppTheme.white,
                ),
              ),
              const SizedBox(height: 24),
              // Terms and Conditions
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _agreeToTerms = !_agreeToTerms;
                      });
                    },
                    child: Container(
                      width: 24,
                      height: 24,
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppTheme.primaryYellow,
                          width: 2,
                        ),
                        borderRadius: BorderRadius.circular(4),
                        color: _agreeToTerms
                            ? AppTheme.primaryYellow
                            : Colors.transparent,
                      ),
                      child: _agreeToTerms
                          ? const Icon(
                              Icons.check,
                              size: 16,
                              color: AppTheme.darkBackground,
                            )
                          : null,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: RichText(
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 12,
                          color: AppTheme.white,
                        ),
                        children: [
                          TextSpan(text: 'By continuing, I confirm that I have read the '),
                          TextSpan(
                            text: 'Terms of Use',
                            style: TextStyle(color: AppTheme.primaryYellow),
                          ),
                          TextSpan(text: ' and '),
                          TextSpan(
                            text: 'Privacy Policy',
                            style: TextStyle(color: AppTheme.primaryYellow),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 40),
              // Sign Up Button
              PrimaryButton(
                text: 'Sign Up',
                onPressed: _agreeToTerms ? _handleSignUp : null,
              ),
              const SizedBox(height: 24),
              // Sign In Link
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Already a Kooves Member?',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppTheme.white,
                    ),
                  ),
                  const SizedBox(width: 8),
                  GestureDetector(
                    onTap: () {
                      // Navigate to sign in screen
                    },
                    child: const Text(
                      'Sign In',
                      style: TextStyle(
                        fontSize: 14,
                        color: AppTheme.primaryYellow,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

