import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_assets.dart';
import '../../widgets/responsive_mobile_frame.dart';
import 'entry_screen.dart';
import 'login_screen.dart';
import 'register_screen.dart';
import 'social_username_screen.dart';
import 'widgets/auth_light_theme.dart';

/// Matches Figma `Sign In/ Sign Up` (4086:5002).
class AuthHubScreen extends StatelessWidget {
  const AuthHubScreen({super.key});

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
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top-right "Continue as a guest"
                    SizedBox(
                      height: 44,
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (_) => const EntryScreen(),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            foregroundColor: AuthLightTokens.bodyText,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 4,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Text(
                            'Continue as a guest',
                            style: GoogleFonts.urbanist(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: AuthLightTokens.bodyText,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Fanned shoe profile cards hero
                    const Expanded(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: _FannedShoeCardsHero(),
                        ),
                      ),
                    ),

                    // Headline & subtitle
                    Text(
                      'Your Journey\nStarts Here.',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 40,
                        fontWeight: FontWeight.w400,
                        height: 1.05,
                        letterSpacing: -0.44,
                        color: AuthLightTokens.darkText,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Join a community giving shoes a second life.',
                      style: GoogleFonts.urbanist(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: AuthLightTokens.mutedText,
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Continue with Email
                    AuthPrimaryLimeButton(
                      text: 'Continue with Email',
                      leadingIcon: Icons.email_rounded,
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const RegisterScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: 12),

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
                                  builder: (_) => const SocialUsernameScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: AuthSocialButton(
                            label: 'Google',
                            isApple: false,
                            onPressed: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const SocialUsernameScreen(),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Already have an account? Sign in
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
                                Navigator.of(context).push(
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
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FannedShoeCardsHero extends StatelessWidget {
  const _FannedShoeCardsHero();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      height: 280,
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          // Left tilted card (lime shoe)
          Positioned(
            left: 16,
            top: 32,
            child: Transform.rotate(
              angle: -8 * math.pi / 180,
              child: _MiniSkeletonCard(
                bgColor: const Color(0xFFE9F6D1),
                imageAsset: AppAssets.onboarding2Shoe,
              ),
            ),
          ),

          // Right tilted card (white high-top shoe on blue)
          Positioned(
            right: 16,
            top: 32,
            child: Transform.rotate(
              angle: 8 * math.pi / 180,
              child: _MiniSkeletonCard(
                bgColor: AuthLightTokens.accentBlue,
                imageAsset: AppAssets.authHightopShoe,
              ),
            ),
          ),

          // Center featured card
          Container(
            width: 204,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF181C21).withValues(alpha: 0.14),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gradient inner box with Featured pill + blue shoe
                Container(
                  height: 144,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Color(0xFFF3F5FE), Color(0xFFD6DCFC)],
                    ),
                  ),
                  child: Stack(
                    children: [
                      Positioned(
                        top: 8,
                        left: 8,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(999),
                          ),
                          child: Text(
                            'Featured',
                            style: GoogleFonts.urbanist(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF606478),
                            ),
                          ),
                        ),
                      ),
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(12, 22, 12, 8),
                          child: Image.asset(
                            AppAssets.onboarding1Shoe,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Shoe Profile',
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 11,
                    color: const Color(0xFF606478),
                  ),
                ),
                Text(
                  'Everyday Runner',
                  style: GoogleFonts.urbanist(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AuthLightTokens.darkText,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFECF6DE),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 5,
                              height: 5,
                              decoration: const BoxDecoration(
                                color: Color(0xFF7AB52D),
                                shape: BoxShape.circle,
                              ),
                            ),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                'Lightly Used',
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.urbanist(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF2E4713),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    Container(
                      width: 24,
                      height: 24,
                      decoration: const BoxDecoration(
                        color: AuthLightTokens.accentBlue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.check_rounded,
                        size: 14,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniSkeletonCard extends StatelessWidget {
  final Color bgColor;
  final String imageAsset;

  const _MiniSkeletonCard({
    required this.bgColor,
    required this.imageAsset,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 148,
      height: 194,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF181C21).withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 122,
            width: double.infinity,
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Image.asset(imageAsset, fit: BoxFit.contain),
          ),
          const SizedBox(height: 12),
          Container(
            width: 74,
            height: 7,
            decoration: BoxDecoration(
              color: const Color(0xFFE6E8F2),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 46,
            height: 7,
            decoration: BoxDecoration(
              color: const Color(0xFFEEEFF6),
              borderRadius: BorderRadius.circular(4),
            ),
          ),
        ],
      ),
    );
  }
}
