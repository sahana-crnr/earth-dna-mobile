import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../core/constants/app_assets.dart';
import '../../widgets/responsive_mobile_frame.dart';
import 'auth_hub_screen.dart';

/// Light-mode 4-screen onboarding flow matching Figma `FTUE+Sign up/Sign in`.
class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  static const Color _bgColor = Color(0xFFECF1FE);
  static const Color _accentBlue = Color(0xFF434AEF);
  static const Color _limeGreen = Color(0xFFB5E076);
  static const Color _darkText = Color(0xFF181C21);
  static const Color _bodyText = Color(0xFF404356);

  final PageController _pageController = PageController();
  int _currentPage = 0;
  int _selectedAngleIndex = 2; // 'Right' active by default on Slide 1
  int _selectedActionIndex = 0; // 'Resell' active by default on Slide 3

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onNext() {
    if (_currentPage < 3) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      _proceedToApp();
    }
  }

  void _onBack() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _proceedToApp() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => const AuthHubScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: ResponsiveMobileFrame(
        backgroundColor: _bgColor,
        child: Stack(
          children: [
            // Soft pastel radial blobs & bottom layered wave background
            const Positioned.fill(child: _OnboardingBackground()),
            SafeArea(
              child: Column(
                children: [
                  // Top bar with right-aligned Skip (hidden on Slide 4)
                  SizedBox(
                    height: 44,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (_currentPage < 3)
                            TextButton(
                              onPressed: _proceedToApp,
                              style: TextButton.styleFrom(
                                foregroundColor: const Color(0xFF363C44),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 4,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: Text(
                                'Skip',
                                style: GoogleFonts.urbanist(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                  height: 20 / 14,
                                  letterSpacing: 0.28,
                                  color: const Color(0xFF363C44),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  // 4-slide PageView
                  Expanded(
                    child: PageView(
                      controller: _pageController,
                      onPageChanged: (index) =>
                          setState(() => _currentPage = index),
                      children: [
                        _buildSlide1(),
                        _buildSlide2(),
                        _buildSlide3(),
                        _buildSlide4(),
                      ],
                    ),
                  ),

                  // Bottom navigation bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                    child: _buildBottomControls(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomControls() {
    if (_currentPage == 3) {
      return SizedBox(
        height: 56,
        child: Row(
          children: [
            _CircleNavButton(
              icon: Icons.chevron_left_rounded,
              backgroundColor: Colors.white,
              iconColor: _darkText,
              hasShadow: true,
              onTap: _onBack,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SizedBox(
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _limeGreen,
                    foregroundColor: _darkText,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(100),
                    ),
                  ),
                  onPressed: _proceedToApp,
                  child: Text(
                    'Get Started',
                    style: GoogleFonts.urbanist(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: _darkText,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      );
    }

    return SizedBox(
      height: 56,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_currentPage > 0)
            _CircleNavButton(
              icon: Icons.chevron_left_rounded,
              backgroundColor: Colors.white,
              iconColor: _darkText,
              hasShadow: true,
              onTap: _onBack,
            )
          else
            const SizedBox(width: 56, height: 56),

          // 4-dot progress pill indicator
          Row(
            mainAxisSize: MainAxisSize.min,
            children: List.generate(4, (index) {
              final isActive = _currentPage == index;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 220),
                margin: const EdgeInsets.symmetric(horizontal: 3),
                width: isActive ? 20 : 6,
                height: 6,
                decoration: BoxDecoration(
                  color: isActive
                      ? _darkText
                      : _darkText.withValues(alpha: 0.22),
                  borderRadius: BorderRadius.circular(999),
                ),
              );
            }),
          ),

          _CircleNavButton(
            icon: Icons.chevron_right_rounded,
            backgroundColor: _limeGreen,
            iconColor: _darkText,
            hasShadow: false,
            onTap: _onNext,
          ),
        ],
      ),
    );
  }

  Widget _buildHeadlineAndBody({
    required String title,
    required String body,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: GoogleFonts.instrumentSans(
              fontSize: 40,
              fontWeight: FontWeight.w400,
              height: 1.05,
              letterSpacing: -0.44,
              color: _darkText,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            body,
            style: GoogleFonts.urbanist(
              fontSize: 16,
              fontWeight: FontWeight.w500,
              height: 1.5,
              letterSpacing: 0.32,
              color: _bodyText,
            ),
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // Slide 1: Every Shoe Has a Story
  // ---------------------------------------------------------------------------
  Widget _buildSlide1() {
    const angles = ['Top', 'Left', 'Right', 'Sole'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(32, 8, 32, 16),
              child: Container(
                width: double.infinity,
                constraints: const BoxConstraints(maxWidth: 355, maxHeight: 430),
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF232C5C).withValues(alpha: 0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: _bgColor,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Stack(
                          children: [
                            // Viewfinder corner brackets
                            Positioned.fill(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  24,
                                  48,
                                  24,
                                  28,
                                ),
                                child: CustomPaint(
                                  painter: _ViewfinderBracketsPainter(
                                    color: const Color(0xFFA7B7FA),
                                  ),
                                ),
                              ),
                            ),
                            // Shoe illustration + subtle ground line
                            Center(
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  40,
                                  16,
                                  16,
                                ),
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Image.asset(
                                        AppAssets.onboarding1Shoe,
                                        height: 155,
                                        fit: BoxFit.contain,
                                      ),
                                      const SizedBox(height: 12),
                                      Container(
                                        width: 210,
                                        height: 2,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
                                          gradient: LinearGradient(
                                            colors: [
                                              _accentBlue.withValues(
                                                alpha: 0.0,
                                              ),
                                              _accentBlue.withValues(
                                                alpha: 0.55,
                                              ),
                                              _accentBlue.withValues(
                                                alpha: 0.0,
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
                            // Top-left status pill
                            Positioned(
                              top: 12,
                              left: 12,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: _accentBlue,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 7),
                                    Text(
                                      '${angles[_selectedAngleIndex]} View',
                                      style: GoogleFonts.urbanist(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: _darkText,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      '${_selectedAngleIndex + 1}/4',
                                      style: GoogleFonts.urbanist(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF606478),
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
                    const SizedBox(height: 10),
                    // Angle chips row
                    Row(
                      children: List.generate(angles.length, (i) {
                        final isCompleted = i < _selectedAngleIndex;
                        final isCurrent = i == _selectedAngleIndex;
                        return Expanded(
                          child: Padding(
                            padding: EdgeInsets.only(
                              right: i < angles.length - 1 ? 6 : 0,
                            ),
                            child: GestureDetector(
                              onTap: () =>
                                  setState(() => _selectedAngleIndex = i),
                              child: Container(
                                height: 42,
                                decoration: BoxDecoration(
                                  color: isCompleted
                                      ? _accentBlue
                                      : isCurrent
                                      ? const Color(0xFFF5F5FF)
                                      : const Color(0xFFEEEFF3),
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    if (isCompleted) ...[
                                      const Icon(
                                        Icons.check_rounded,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(width: 4),
                                    ],
                                    Text(
                                      angles[i],
                                      style: GoogleFonts.urbanist(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: isCompleted
                                            ? Colors.white
                                            : isCurrent
                                            ? _accentBlue
                                            : const Color(0xFF505468),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        );
                      }),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        _buildHeadlineAndBody(
          title: 'Every Shoe\nHas a Story',
          body:
              "Use your camera to scan your shoes, discover what they're made of, and explore what they could become next.",
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Slide 2: Know Your ShoeDNA
  // ---------------------------------------------------------------------------
  Widget _buildSlide2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: 355,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                  SizedBox(
                    width: double.infinity,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        // White outer card
                        Container(
                          width: double.infinity,
                          constraints: const BoxConstraints(maxWidth: 350),
                          padding: const EdgeInsets.all(11),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF232C5C)
                                    .withValues(alpha: 0.08),
                                blurRadius: 24,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // Royal blue card area
                              Container(
                                height: 245,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: _accentBlue,
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: Stack(
                                  children: [
                                    // Subtle darker floor band at bottom
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      bottom: 0,
                                      height: 52,
                                      child: Container(
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF353CE0),
                                          borderRadius: BorderRadius.vertical(
                                            bottom: Radius.circular(14),
                                          ),
                                        ),
                                      ),
                                    ),
                                    Center(
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 24,
                                        ),
                                        child: Image.asset(
                                          AppAssets.onboarding2Shoe,
                                          height: 145,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              // Bottom "97.2% ID Match" row
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      height: 40,
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF7F8FC),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                        border: Border.all(
                                          color: const Color(0xFFECEDF6),
                                        ),
                                      ),
                                      child: Center(
                                        child: RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: '97.2%  ',
                                                style: GoogleFonts.urbanist(
                                                  fontSize: 15,
                                                  fontWeight: FontWeight.w700,
                                                  color: _darkText,
                                                ),
                                              ),
                                              TextSpan(
                                                text: 'ID Match',
                                                style: GoogleFonts.urbanist(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color:
                                                      const Color(0xFF505468),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Container(
                                    width: 40,
                                    height: 40,
                                    decoration: const BoxDecoration(
                                      color: _accentBlue,
                                      shape: BoxShape.circle,
                                    ),
                                    child: const Icon(
                                      Icons.north_east_rounded,
                                      size: 18,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Floating pill: EVA Foam 45% (top-right)
                        const Positioned(
                          top: 36,
                          right: 4,
                          child: _MaterialCalloutPill(
                            dotColor: Color(0xFF9BAEFB),
                            label: 'EVA Foam',
                            percentage: '45%',
                          ),
                        ),
                        // Floating pill: Leather 26% (middle-left)
                        const Positioned(
                          top: 124,
                          left: 4,
                          child: _MaterialCalloutPill(
                            dotColor: _limeGreen,
                            label: 'Leather',
                            percentage: '26%',
                          ),
                        ),
                        // Floating pill: Natural Rubber 19% (bottom-right)
                        const Positioned(
                          bottom: 72,
                          right: 4,
                          child: _MaterialCalloutPill(
                            dotColor: _darkText,
                            label: 'Natural Rubber',
                            percentage: '19%',
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),
                  // SHOEDNA SCAN badge
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF232C5C)
                              .withValues(alpha: 0.06),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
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
                        const SizedBox(width: 8),
                        Text(
                          'SHOEDNA™ SCAN',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.4,
                            color: _darkText,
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
          ),
        ),
        _buildHeadlineAndBody(
          title: 'Know Your\nShoeDNA',
          body:
              "There's more to your shoes than meets the eye. Uncover their identity, materials, and environmental footprint.",
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Slide 3: The Next Chapter Is Yours
  // ---------------------------------------------------------------------------
  Widget _buildSlide3() {
    final actions = [
      (
        label: 'Resell',
        icon: Icons.local_offer_outlined,
        recommended: true,
        desc:
            'Lightly used and worth about \$64, so these are ready for a new owner.',
      ),
      (
        label: 'Donate',
        icon: Icons.favorite_border_rounded,
        recommended: false,
        desc:
            'In great condition to support someone in your local community.',
      ),
      (
        label: 'Repair',
        icon: Icons.build_outlined,
        recommended: false,
        desc:
            'Extend their lifespan with nearby cobbler and restoration spots.',
      ),
      (
        label: 'Recycle',
        icon: Icons.recycling_rounded,
        recommended: false,
        desc:
            'Keep EVA foam and rubber out of landfills through drop-off hubs.',
      ),
    ];

    final currentAction = actions[_selectedActionIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: 380,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                  // Top shoe summary card
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF232C5C)
                              .withValues(alpha: 0.06),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 118,
                          height: 86,
                          decoration: BoxDecoration(
                            color: const Color(0xFFE9F6D1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Image.asset(
                              AppAssets.onboarding1Shoe,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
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
                              Text(
                                'Lightly Used',
                                style: GoogleFonts.urbanist(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: _darkText,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Est. Resale Value',
                                style: GoogleFonts.spaceGrotesk(
                                  fontSize: 11,
                                  color: const Color(0xFF606478),
                                ),
                              ),
                              Text(
                                '\$64',
                                style: GoogleFonts.urbanist(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: _darkText,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Branching connector curves
                  SizedBox(
                    height: 64,
                    width: double.infinity,
                    child: CustomPaint(
                      painter: _BranchConnectorsPainter(
                        activeIndex: _selectedActionIndex,
                        activeColor: _accentBlue,
                        inactiveColor: const Color(0xFFC5CCE2),
                      ),
                    ),
                  ),

                  // 4 Action buttons row
                  Row(
                    children: List.generate(actions.length, (i) {
                      final act = actions[i];
                      final isSelected = i == _selectedActionIndex;
                      return Expanded(
                        child: Padding(
                          padding: EdgeInsets.only(
                            right: i < actions.length - 1 ? 10 : 0,
                          ),
                          child: GestureDetector(
                            onTap: () =>
                                setState(() => _selectedActionIndex = i),
                            child: Container(
                              height: 76,
                              decoration: BoxDecoration(
                                color: isSelected ? _accentBlue : Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF232C5C)
                                        .withValues(alpha: 0.06),
                                    blurRadius: 12,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 32,
                                    height: 32,
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.white
                                          : const Color(0xFFECECFF),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      act.icon,
                                      size: 16,
                                      color: _accentBlue,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    act.label,
                                    style: GoogleFonts.manrope(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: isSelected
                                          ? Colors.white
                                          : _darkText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 14),

                  // Bottom recommendation description card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF3F6FF),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.8),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              currentAction.label,
                              style: GoogleFonts.urbanist(
                                fontSize: 19,
                                fontWeight: FontWeight.w600,
                                color: _darkText,
                              ),
                            ),
                            if (currentAction.recommended) ...[
                              const SizedBox(width: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 2,
                                ),
                                decoration: BoxDecoration(
                                  color: _limeGreen,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  'Recommended',
                                  style: GoogleFonts.spaceGrotesk(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF1C1A42),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          currentAction.desc,
                          style: GoogleFonts.urbanist(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            height: 1.4,
                            color: _bodyText,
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
          ),
        ),
        _buildHeadlineAndBody(
          title: 'The Next Chapter\nIs Yours',
          body:
              "Give your shoes a new purpose. With your location, we'll help you find nearby places to resell, donate, repair, or recycle.",
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // Slide 4: Make Your Impact Visible
  // ---------------------------------------------------------------------------
  Widget _buildSlide4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: SizedBox(
                  width: 365,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                  SizedBox(
                    width: 360,
                    height: 325,
                    child: Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.center,
                      children: [
                        // Concentric rings
                        CustomPaint(
                          size: const Size(320, 320),
                          painter: _ConcentricRingsPainter(
                            color: const Color(0xFFD6DEF8),
                          ),
                        ),
                        // Center hexagonal level 1 badge
                        Image.asset(
                          AppAssets.onboarding4Badge,
                          width: 116,
                          height: 116,
                          fit: BoxFit.contain,
                        ),

                        // 5 Avatar nodes with action badges
                        const Positioned(
                          top: 18,
                          left: 175,
                          child: _AvatarWithBadge(
                            asset: AppAssets.onboarding4Avatar1,
                            badgeIcon: Icons.favorite_border_rounded,
                          ),
                        ),
                        const Positioned(
                          top: 76,
                          right: 16,
                          child: _AvatarWithBadge(
                            asset: AppAssets.onboarding4Avatar2,
                            badgeIcon: Icons.local_offer_outlined,
                          ),
                        ),
                        const Positioned(
                          bottom: 72,
                          right: 14,
                          child: _AvatarWithBadge(
                            asset: AppAssets.onboarding4Avatar3,
                            badgeIcon: Icons.recycling_rounded,
                          ),
                        ),
                        const Positioned(
                          bottom: 84,
                          left: 34,
                          child: _AvatarWithBadge(
                            asset: AppAssets.onboarding4Avatar4,
                            badgeIcon: Icons.build_outlined,
                          ),
                        ),
                        const Positioned(
                          top: 90,
                          left: 20,
                          child: _AvatarWithBadge(
                            asset: AppAssets.onboarding4Avatar5,
                            badgeIcon: Icons.eco_outlined,
                          ),
                        ),

                        // Top-left floating quote card (Maya)
                        const Positioned(
                          top: 4,
                          left: 6,
                          child: _QuoteCard(
                            quote: '“Donated my old\nrunners to a shelter.”',
                            avatarAsset: AppAssets.onboarding4Avatar1,
                            name: 'Maya',
                            badgeLabel: 'Rising Star',
                            badgeColor: Color(0xFFB56B0A),
                          ),
                        ),

                        // Bottom-right floating quote card (Leo)
                        const Positioned(
                          bottom: 10,
                          right: 8,
                          child: _QuoteCard(
                            quote: '“Resoled my boots\ninstead of buying new.”',
                            avatarAsset: AppAssets.onboarding4Avatar4,
                            name: 'Leo',
                            badgeLabel: 'Sole Legend',
                            badgeColor: Color(0xFFD11A8B),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Social proof pill: 12,480 pairs given a second life
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF5FBEA),
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF232C5C)
                              .withValues(alpha: 0.06),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AppAssets.onboarding4AvatarsGroup,
                            height: 26,
                            fit: BoxFit.contain,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            '12,480 ',
                            style: GoogleFonts.urbanist(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                              color: _darkText,
                            ),
                          ),
                          Text(
                            'pairs given a second life',
                            style: GoogleFonts.urbanist(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF505468),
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
          ),
        ),
        _buildHeadlineAndBody(
          title: 'Make Your\nImpact Visible',
          body:
              'Earn badges, share your shoe stories, and inspire others to take action.',
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// =============================================================================
// Helper Widgets & Custom Painters
// =============================================================================

class _CircleNavButton extends StatelessWidget {
  final IconData icon;
  final Color backgroundColor;
  final Color iconColor;
  final bool hasShadow;
  final VoidCallback onTap;

  const _CircleNavButton({
    required this.icon,
    required this.backgroundColor,
    required this.iconColor,
    required this.hasShadow,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          boxShadow: hasShadow
              ? [
                  BoxShadow(
                    color: const Color(0xFF232C5C).withValues(alpha: 0.08),
                    blurRadius: 14,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Icon(icon, size: 28, color: iconColor),
      ),
    );
  }
}

class _MaterialCalloutPill extends StatelessWidget {
  final Color dotColor;
  final String label;
  final String percentage;

  const _MaterialCalloutPill({
    required this.dotColor,
    required this.label,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF181C21).withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            label,
            style: GoogleFonts.urbanist(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF181C21),
            ),
          ),
          const SizedBox(width: 5),
          Text(
            percentage,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF505862),
            ),
          ),
        ],
      ),
    );
  }
}

class _AvatarWithBadge extends StatelessWidget {
  final String asset;
  final IconData badgeIcon;

  const _AvatarWithBadge({
    required this.asset,
    required this.badgeIcon,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 50,
      height: 50,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          ClipOval(
            child: Image.asset(
              asset,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                color: const Color(0xFF434AEF),
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 1.5),
              ),
              child: Icon(badgeIcon, size: 11, color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuoteCard extends StatelessWidget {
  final String quote;
  final String avatarAsset;
  final String name;
  final String badgeLabel;
  final Color badgeColor;

  const _QuoteCard({
    required this.quote,
    required this.avatarAsset,
    required this.name,
    required this.badgeLabel,
    required this.badgeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 172,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF232C5C).withValues(alpha: 0.1),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            quote,
            style: GoogleFonts.manrope(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.35,
              color: const Color(0xFF181C21),
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              children: [
                ClipOval(
                  child: Image.asset(
                    avatarAsset,
                    width: 18,
                    height: 18,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 6),
                Text(
                  name,
                  style: GoogleFonts.urbanist(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF505468),
                  ),
                ),
                const SizedBox(width: 6),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: badgeColor,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    badgeLabel,
                    style: GoogleFonts.urbanist(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _OnboardingBackground extends StatelessWidget {
  const _OnboardingBackground();

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      painter: _OnboardingBackgroundPainter(),
    );
  }
}

class _OnboardingBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Soft radial pastel blobs
    final topBlob = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFD5DDFE).withValues(alpha: 0.9),
          const Color(0xFFECF1FE).withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.15, size.height * 0.12),
          radius: size.width * 0.7,
        ),
      );
    canvas.drawCircle(
      Offset(size.width * 0.15, size.height * 0.12),
      size.width * 0.7,
      topBlob,
    );

    final midBlob = Paint()
      ..shader = RadialGradient(
        colors: [
          const Color(0xFFDCE2FF).withValues(alpha: 0.8),
          const Color(0xFFECF1FE).withValues(alpha: 0.0),
        ],
      ).createShader(
        Rect.fromCircle(
          center: Offset(size.width * 0.85, size.height * 0.42),
          radius: size.width * 0.6,
        ),
      );
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.42),
      size.width * 0.6,
      midBlob,
    );

    // Subtle layered white waves at bottom third (matches Figma bottom curves)
    final wave1 = Path()
      ..moveTo(0, size.height * 0.63)
      ..quadraticBezierTo(
        size.width * 0.35,
        size.height * 0.57,
        size.width,
        size.height * 0.64,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      wave1,
      Paint()..color = Colors.white.withValues(alpha: 0.42),
    );

    final wave2 = Path()
      ..moveTo(0, size.height * 0.71)
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.64,
        size.width,
        size.height * 0.70,
      )
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      wave2,
      Paint()..color = Colors.white.withValues(alpha: 0.65),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _ViewfinderBracketsPainter extends CustomPainter {
  final Color color;

  _ViewfinderBracketsPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0
      ..strokeCap = StrokeCap.round;

    const len = 24.0;
    const r = 12.0;

    // Top-left
    canvas.drawPath(
      Path()
        ..moveTo(0, len)
        ..lineTo(0, r)
        ..quadraticBezierTo(0, 0, r, 0)
        ..lineTo(len, 0),
      paint,
    );
    // Top-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - len, 0)
        ..lineTo(size.width - r, 0)
        ..quadraticBezierTo(size.width, 0, size.width, r)
        ..lineTo(size.width, len),
      paint,
    );
    // Bottom-left
    canvas.drawPath(
      Path()
        ..moveTo(0, size.height - len)
        ..lineTo(0, size.height - r)
        ..quadraticBezierTo(0, size.height, r, size.height)
        ..lineTo(len, size.height),
      paint,
    );
    // Bottom-right
    canvas.drawPath(
      Path()
        ..moveTo(size.width - len, size.height)
        ..lineTo(size.width - r, size.height)
        ..quadraticBezierTo(
          size.width,
          size.height,
          size.width,
          size.height - r,
        )
        ..lineTo(size.width, size.height - len),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant _ViewfinderBracketsPainter oldDelegate) =>
      oldDelegate.color != color;
}

class _BranchConnectorsPainter extends CustomPainter {
  final int activeIndex;
  final Color activeColor;
  final Color inactiveColor;

  _BranchConnectorsPainter({
    required this.activeIndex,
    required this.activeColor,
    required this.inactiveColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final start = Offset(size.width * 0.5, 0);
    // Target centers for 4 equally spaced cards with 10px gap
    final targets = [0.115, 0.372, 0.628, 0.885];

    for (var i = 0; i < targets.length; i++) {
      final isActive = i == activeIndex;
      if (isActive) continue; // draw active last so it sits on top
      _drawCurve(canvas, start, Offset(size.width * targets[i], size.height),
          inactiveColor, 1.3);
    }
    _drawCurve(
      canvas,
      start,
      Offset(size.width * targets[activeIndex], size.height),
      activeColor,
      2.2,
    );
  }

  void _drawCurve(
    Canvas canvas,
    Offset start,
    Offset end,
    Color color,
    double width,
  ) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    final path = Path()
      ..moveTo(start.dx, start.dy)
      ..cubicTo(
        start.dx,
        end.dy * 0.55,
        end.dx,
        end.dy * 0.35,
        end.dx,
        end.dy,
      );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BranchConnectorsPainter oldDelegate) =>
      oldDelegate.activeIndex != activeIndex;
}

class _ConcentricRingsPainter extends CustomPainter {
  final Color color;

  _ConcentricRingsPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()
      ..color = color.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    canvas.drawCircle(center, size.width * 0.32, paint);
    canvas.drawCircle(center, size.width * 0.46, paint);
    canvas.drawCircle(center, size.width * 0.58, paint);
  }

  @override
  bool shouldRepaint(covariant _ConcentricRingsPainter oldDelegate) => false;
}
