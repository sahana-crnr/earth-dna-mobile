import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/responsive_mobile_frame.dart';
import 'entry_screen.dart';
import 'login_screen.dart';
import 'widgets/auth_light_theme.dart';

/// Matches Figma `Apple & Google — Sign up` (4086:5152): "One Last Thing...".
class SocialUsernameScreen extends StatefulWidget {
  const SocialUsernameScreen({super.key});

  @override
  State<SocialUsernameScreen> createState() => _SocialUsernameScreenState();
}

class _SocialUsernameScreenState extends State<SocialUsernameScreen> {
  final _usernameController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  void _handleContinue() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const EntryScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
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
                      const SizedBox(height: 20),
                      Text(
                        'One Last Thing...',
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
                        "Let's personalize your S.H.O.E.S. experience.",
                        style: GoogleFonts.urbanist(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AuthLightTokens.bodyText,
                        ),
                      ),
                      const SizedBox(height: 32),

                      AuthPillTextField(
                        controller: _usernameController,
                        label: 'Username',
                        hint: 'Choose a username',
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Please choose a username'
                            : null,
                      ),
                      const SizedBox(height: 28),

                      AuthPrimaryLimeButton(
                        text: 'Continue',
                        onPressed: _handleContinue,
                      ),
                      const SizedBox(height: 22),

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
                                  color: AuthLightTokens.bodyText,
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
