import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_assets.dart';
import '../../widgets/responsive_mobile_frame.dart';
import '../navigation/main_nav_scaffold.dart';
import '../scan/camera_capture_screen.dart';
import 'widgets/auth_light_theme.dart';

/// Matches Figma `Entry` (4086:5076): "Where Would You Like to Begin?".
class EntryScreen extends StatelessWidget {
  const EntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthLightTokens.bgColor,
      body: ResponsiveMobileFrame(
        backgroundColor: AuthLightTokens.bgColor,
        child: Stack(
          children: [
            const Positioned.fill(child: _EntryArcBackground()),
            SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 4),
                    const AuthBackButton(),

                    // Shoe + floating info cards
                    const Expanded(
                      child: Center(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: _EntryHeroComposition(),
                        ),
                      ),
                    ),

                    Text(
                      'Where Would You\nLike to Begin?',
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
                      'Discover your ShoeDNA or take a look around. Your journey, your pace.',
                      style: GoogleFonts.urbanist(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        height: 1.45,
                        color: AuthLightTokens.bodyText,
                      ),
                    ),
                    const SizedBox(height: 24),

                    // Start My First Scan
                    AuthPrimaryLimeButton(
                      text: 'Start My First Scan',
                      trailingIcon: Icons.chevron_right_rounded,
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                          MaterialPageRoute(
                            builder: (_) => const CameraCaptureScreen(),
                          ),
                          (route) => false,
                        );
                      },
                    ),
                    const SizedBox(height: 12),

                    // Explore the App
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AuthLightTokens.titleText,
                          side: const BorderSide(
                            color: Color(0xFFD0D6E8),
                            width: 1.2,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        onPressed: () {
                          Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(
                              builder: (_) => const MainNavScaffold(),
                            ),
                            (route) => false,
                          );
                        },
                        child: Text(
                          'Explore the App',
                          style: GoogleFonts.urbanist(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AuthLightTokens.titleText,
                          ),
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

class _EntryHeroComposition extends StatelessWidget {
  const _EntryHeroComposition();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 360,
      height: 310,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.center,
        children: [
          // Soft mint/blue blobs behind shoe
          Positioned(
            bottom: 18,
            left: 20,
            child: Container(
              width: 140,
              height: 90,
              decoration: BoxDecoration(
                color: const Color(0xFFB5E6CD).withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(60),
              ),
            ),
          ),
          Positioned(
            bottom: 12,
            right: 24,
            child: Container(
              width: 160,
              height: 90,
              decoration: BoxDecoration(
                color: const Color(0xFFCCE5FF).withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(60),
              ),
            ),
          ),

          // Main blue shoe
          Positioned(
            bottom: 30,
            child: Image.asset(
              AppAssets.onboarding1Shoe,
              width: 280,
              fit: BoxFit.contain,
            ),
          ),

          // Est. Resale card (top-right)
          Positioned(
            top: 8,
            right: 28,
            child: _FloatingEntryCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Est. Resale',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 11,
                      color: const Color(0xFF606478),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 18,
                        height: 18,
                        decoration: const BoxDecoration(
                          color: AuthLightTokens.limeGreen,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_offer_outlined,
                          size: 11,
                          color: AuthLightTokens.darkText,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '\$64',
                        style: GoogleFonts.urbanist(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AuthLightTokens.darkText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Condition card (mid-left)
          Positioned(
            top: 60,
            left: 14,
            child: _FloatingEntryCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Condition',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 11,
                      color: const Color(0xFF606478),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          color: Color(0xFF7AB52D),
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        'Lightly Used',
                        style: GoogleFonts.urbanist(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AuthLightTokens.darkText,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // Materials card (mid-right)
          Positioned(
            top: 108,
            right: 8,
            child: _FloatingEntryCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Materials',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 11,
                      color: const Color(0xFF606478),
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: 142,
                    height: 6,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(999),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 33,
                            child: Container(color: AuthLightTokens.limeGreen),
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            flex: 56,
                            child: Container(color: const Color(0xFF9BAEFB)),
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            flex: 24,
                            child: Container(color: AuthLightTokens.darkText),
                          ),
                          const SizedBox(width: 2),
                          Expanded(
                            flex: 26,
                            child: Container(color: const Color(0xFFDDDFE8)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Leather · EVA · Rubber',
                    style: GoogleFonts.urbanist(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: AuthLightTokens.darkText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FloatingEntryCard extends StatelessWidget {
  final Widget child;

  const _FloatingEntryCard({required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF232C5C).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

class _EntryArcBackground extends StatelessWidget {
  const _EntryArcBackground();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(child: AuthLightBackground()),
        Positioned(
          top: 220,
          left: -120,
          right: -120,
          bottom: 0,
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  const Color(0xFFD6EBFF).withValues(alpha: 0.45),
                  Colors.white.withValues(alpha: 0.9),
                ],
              ),
              borderRadius: const BorderRadius.vertical(
                top: Radius.elliptical(420, 140),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
