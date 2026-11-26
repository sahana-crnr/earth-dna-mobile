import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/responsive_mobile_frame.dart';
import 'entry_screen.dart';
import 'login_screen.dart';
import 'widgets/auth_light_theme.dart';

/// Matches Figma `Email — Sign up` (4086:5130): "Your next step starts here.".
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _emailController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AuthProvider>(context, listen: false);
    final success = await auth.register(
      fullName: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text,
      country: 'USA',
      zipCode: '',
    );

    if (!mounted) return;
    if (success) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const EntryScreen()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(auth.errorMessage ?? 'Registration failed'),
          backgroundColor: AppColors.error,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: AuthLightTokens.bgColor,
      body: ResponsiveMobileFrame(
        backgroundColor: AuthLightTokens.bgColor,
        child: Stack(
          children: [
            const Positioned.fill(child: AuthLightBackground()),
            SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 8,
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const AuthBackButton(),
                      const SizedBox(height: 16),
                      Text(
                        'Your next step\nstarts here.',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 40,
                          fontWeight: FontWeight.w400,
                          height: 1.05,
                          letterSpacing: -0.44,
                          color: AuthLightTokens.titleText,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        'Join a community giving shoes a second life.',
                        style: GoogleFonts.urbanist(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AuthLightTokens.bodyText,
                        ),
                      ),
                      const SizedBox(height: 28),

                      AuthPillTextField(
                        controller: _emailController,
                        label: 'Email',
                        hint: 'Enter your email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => v == null || !v.contains('@')
                            ? 'Enter a valid email'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      AuthPillTextField(
                        controller: _usernameController,
                        label: 'Username',
                        hint: 'Choose a username',
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Choose a username'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      AuthPillTextField(
                        controller: _passwordController,
                        label: 'Password',
                        hint: 'Create a password',
                        isPassword: true,
                        validator: (v) => v == null || v.length < 8
                            ? 'Password must be at least 8 characters'
                            : null,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Use at least 8 characters, with a number and a symbol.',
                        style: GoogleFonts.urbanist(
                          fontSize: 13.5,
                          fontWeight: FontWeight.w500,
                          color: AuthLightTokens.mutedText,
                        ),
                      ),
                      const SizedBox(height: 28),

                      AuthPrimaryLimeButton(
                        text: 'Create account',
                        isLoading: auth.isLoading,
                        onPressed: _handleRegister,
                      ),
                      const SizedBox(height: 20),

                      Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Already have an account? ',
                                style: GoogleFonts.urbanist(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  color: AuthLightTokens.mutedText,
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  Navigator.of(context).pushReplacement(
                                    MaterialPageRoute(
                                      builder: (_) => const LoginScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Sign in',
                                  style: GoogleFonts.urbanist(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                    color: AuthLightTokens.linkGreen,
                                    decoration: TextDecoration.underline,
                                    decorationColor: AuthLightTokens.linkGreen,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 14),

                      Center(
                        child: Text(
                          'By creating an account, you agree to our\nTerms of Service and Privacy Policy.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.urbanist(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                            color: AuthLightTokens.mutedText,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
