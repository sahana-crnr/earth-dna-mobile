import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/responsive_mobile_frame.dart';
import '../navigation/main_nav_scaffold.dart';
import 'register_screen.dart';
import 'social_username_screen.dart';
import 'widgets/auth_light_theme.dart';

/// Matches Figma `Sign in` (4086:5169): "Welcome back.".
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _showForgotPasswordModal(BuildContext context) {
    final emailModalController = TextEditingController(
      text: _emailController.text.trim(),
    );
    final modalFormKey = GlobalKey<FormState>();
    bool isSubmitting = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 430),
      builder: (ctx) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: SizedBox(
            width: MediaQuery.of(context).size.width.clamp(0.0, 430.0),
            child: StatefulBuilder(
              builder: (modalCtx, setModalState) {
                final bottomInset = MediaQuery.of(modalCtx).viewInsets.bottom;
                return Container(
                  padding: EdgeInsets.fromLTRB(24, 16, 24, 24 + bottomInset),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(28),
                    ),
                  ),
                  child: SingleChildScrollView(
                    child: Form(
                      key: modalFormKey,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Container(
                              width: 40,
                              height: 4,
                              decoration: BoxDecoration(
                                color: const Color(0xFFD0D6E4),
                                borderRadius: BorderRadius.circular(2),
                              ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Reset Password',
                                style: GoogleFonts.instrumentSans(
                                  color: AuthLightTokens.titleText,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.close,
                                  color: AuthLightTokens.mutedText,
                                  size: 20,
                                ),
                                onPressed: () => Navigator.pop(modalCtx),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Text(
                            "Enter the email address associated with your account and we'll send you a password reset link.",
                            style: GoogleFonts.urbanist(
                              color: AuthLightTokens.mutedText,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 20),
                          AuthPillTextField(
                            controller: emailModalController,
                            label: 'Email address',
                            hint: 'name@example.com',
                            keyboardType: TextInputType.emailAddress,
                            validator: (v) => v == null || !v.contains('@')
                                ? 'Enter a valid email'
                                : null,
                          ),
                          const SizedBox(height: 22),
                          AuthPrimaryLimeButton(
                            text: 'Send Reset Link',
                            isLoading: isSubmitting,
                            onPressed: () async {
                              if (!modalFormKey.currentState!.validate()) {
                                return;
                              }
                              setModalState(() => isSubmitting = true);

                              final auth = Provider.of<AuthProvider>(
                                context,
                                listen: false,
                              );
                              final ok = await auth.forgotPassword(
                                emailModalController.text.trim(),
                              );

                              if (modalCtx.mounted) {
                                Navigator.pop(modalCtx);
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      ok
                                          ? 'If an account exists for that email, a password reset link has been sent.'
                                          : (auth.errorMessage ??
                                                'Could not send reset link. Try again.'),
                                    ),
                                    backgroundColor: ok
                                        ? AppColors.success
                                        : AppColors.error,
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleLogin() async {
    if (!_formKey.currentState!.validate()) return;

    final auth = Provider.of<AuthProvider>(context, listen: false);
    final success = await auth.login(
      _emailController.text.trim(),
      _passwordController.text,
    );

    if (!mounted) return;
    if (success) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const MainNavScaffold()),
        (route) => false,
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(auth.errorMessage ?? 'Login failed'),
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
                        'Welcome back.',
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
                        'Your shoe journey continues here.',
                        style: GoogleFonts.urbanist(
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                          color: AuthLightTokens.bodyText,
                        ),
                      ),
                      const SizedBox(height: 28),

                      AuthPillTextField(
                        controller: _emailController,
                        label: 'Username or email',
                        hint: 'Enter username or email',
                        keyboardType: TextInputType.emailAddress,
                        validator: (v) => v == null || v.trim().isEmpty
                            ? 'Enter your username or email'
                            : null,
                      ),
                      const SizedBox(height: 16),

                      AuthPillTextField(
                        controller: _passwordController,
                        label: 'Password',
                        hint: 'Enter your password',
                        isPassword: true,
                        validator: (v) => v == null || v.length < 6
                            ? 'Password too short'
                            : null,
                      ),
                      const SizedBox(height: 10),

                      Align(
                        alignment: Alignment.centerRight,
                        child: GestureDetector(
                          onTap: () => _showForgotPasswordModal(context),
                          child: Text(
                            'Forgot password?',
                            style: GoogleFonts.urbanist(
                              color: AuthLightTokens.linkGreen,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 24),

                      AuthPrimaryLimeButton(
                        text: 'Sign in',
                        isLoading: auth.isLoading,
                        onPressed: _handleLogin,
                      ),
                      const SizedBox(height: 24),

                      // "or continue with" divider
                      Row(
                        children: [
                          const Expanded(
                            child: Divider(
                              color: Color(0xFFBCC2CA),
                              thickness: 1,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            child: Text(
                              'or continue with',
                              style: GoogleFonts.urbanist(
                                fontSize: 14,
                                fontWeight: FontWeight.w500,
                                color: AuthLightTokens.mutedText,
                              ),
                            ),
                          ),
                          const Expanded(
                            child: Divider(
                              color: Color(0xFFBCC2CA),
                              thickness: 1,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),

                      // Apple | Google row
                      Row(
                        children: [
                          Expanded(
                            child: AuthSocialButton(
                              label: 'Apple',
                              isApple: true,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const SocialUsernameScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AuthSocialButton(
                              label: 'Google',
                              isApple: false,
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        const SocialUsernameScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 24),

                      Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'New to the community? ',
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
                                      builder: (_) => const RegisterScreen(),
                                    ),
                                  );
                                },
                                child: Text(
                                  'Sign up',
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
