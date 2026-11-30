import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_assets.dart';
import '../../models/shoe_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/shoes_provider.dart';
import '../../widgets/responsive_mobile_frame.dart';
import '../shoes/my_shoes_screen.dart';
import '../shoes/shoe_profile_screen.dart';
import 'settings_screen.dart';
import 'settings_subscreens.dart';
import 'settings_widgets.dart';

class _BadgeSpec {
  final String title;
  final String description;
  final int requiredPairs;
  final String asset;
  final String fallbackNumber;

  const _BadgeSpec({
    required this.title,
    required this.description,
    required this.requiredPairs,
    required this.asset,
    required this.fallbackNumber,
  });
}

const List<_BadgeSpec> _kProfileBadges = [
  _BadgeSpec(
    title: 'Sole Saver',
    description: 'Scan or keep your first pair of shoes in circulation.',
    requiredPairs: 1,
    asset: AppAssets.onboarding4Badge,
    fallbackNumber: '1',
  ),
  _BadgeSpec(
    title: 'Second Life Hero',
    description: 'Give 3 pairs a documented second life.',
    requiredPairs: 3,
    asset: AppAssets.profileBadge3,
    fallbackNumber: '3',
  ),
  _BadgeSpec(
    title: 'Circular Champion',
    description: 'Keep 5 pairs out of landfills through reuse or recycling.',
    requiredPairs: 5,
    asset: AppAssets.profileBadge5,
    fallbackNumber: '5',
  ),
  _BadgeSpec(
    title: 'Sole Legend',
    description: 'Reach 10 pairs tracked in your circular footprint.',
    requiredPairs: 10,
    asset: AppAssets.profileBadge10,
    fallbackNumber: '10',
  ),
];

/// Matches Figma `Profile` (4086:2731) wired to live AuthProvider & ShoesProvider.
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);
    final shoes = Provider.of<ShoesProvider>(context);
    final userName = (auth.currentUser?.fullName.isNotEmpty == true)
        ? auth.currentUser!.fullName
        : (auth.isAuthenticated ? 'Sole Saver' : 'Guest Healer');

    final shoeList = shoes.shoes;
    final pairCount = shoes.summary?.pairsScanned ?? shoeList.length;
    final resoldCount = shoeList
        .where((s) => s.actionTaken.toLowerCase().contains('res'))
        .length;
    final donatedCount = shoeList
        .where((s) => s.actionTaken.toLowerCase().contains('donat'))
        .length;
    final recycledCount = shoeList
        .where((s) => s.actionTaken.toLowerCase().contains('recycl'))
        .length;
    final repairedCount = shoeList
        .where((s) => s.actionTaken.toLowerCase().contains('repair'))
        .length;

    final actionTotal =
        resoldCount + donatedCount + recycledCount + repairedCount;
    final xp = (pairCount * 100) + (actionTotal * 75);
    final badgeProgress = pairCount.clamp(0, 10);
    final remainingToNext = (10 - badgeProgress).clamp(0, 10);
    final milesExtended = pairCount * 200;
    final estimatedResale = shoes.summary?.totalResaleValue ?? 0;

    final listedShoes = shoeList
        .where(
          (s) =>
              s.actionTaken.toLowerCase().contains('res') ||
              (s.recommendedAction?.toLowerCase().contains('res') ?? false),
        )
        .toList();

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        body: SafeArea(
          child: ResponsiveMobileFrame(
            backgroundColor: const Color(0xFFF6F7FB),
            child: Column(
              children: [
                // AppBar: Back, Profile, Settings
                Padding(
                  padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.chevron_left_rounded,
                          size: 28,
                          color: Color(0xFF181C21),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                      Text(
                        'Profile',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF181C21),
                        ),
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.settings_outlined,
                          size: 24,
                          color: Color(0xFF181C21),
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const SettingsScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // User Header Row
                        Row(
                          children: [
                            ClipOval(
                              child: Image.asset(
                                AppAssets.avatar,
                                width: 58,
                                height: 58,
                                fit: BoxFit.cover,
                                errorBuilder: (_, _, _) => Container(
                                  width: 58,
                                  height: 58,
                                  color: const Color(0xFFE2E8F0),
                                  child: const Icon(Icons.person, size: 28),
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    userName,
                                    style: GoogleFonts.instrumentSans(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF181C21),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1B696B),
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                        ),
                                        child: Text(
                                          auth.isAuthenticated
                                              ? 'Contributor'
                                              : 'Guest',
                                          style: GoogleFonts.urbanist(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 3,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFE5EAFA),
                                          borderRadius: BorderRadius.circular(
                                            999,
                                          ),
                                        ),
                                        child: Text(
                                          '$xp XP',
                                          style: GoogleFonts.urbanist(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xFF333952),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(
                                Icons.edit_outlined,
                                size: 22,
                                color: Color(0xFF181C21),
                              ),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (_) => const EditProfileScreen(),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),

                        const SizedBox(height: 18),

                        // Blue Circular Champion Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(18),
                            gradient: const LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [Color(0xFF3743EC), Color(0xFF5D6AFD)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF3D4AF0)
                                    .withValues(alpha: 0.25),
                                blurRadius: 18,
                                offset: const Offset(0, 8),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'Circular Champion',
                                          style: GoogleFonts.instrumentSans(
                                            fontSize: 24,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                        ),
                                        const SizedBox(height: 10),
                                        Wrap(
                                          spacing: 4,
                                          runSpacing: 4,
                                          children: List.generate(10, (i) {
                                            final filled = i < badgeProgress;
                                            return Container(
                                              width: 18,
                                              height: 18,
                                              decoration: BoxDecoration(
                                                color: filled
                                                    ? const Color(0xFFB5E076)
                                                    : Colors.white
                                                        .withValues(alpha: 0.28),
                                                shape: BoxShape.circle,
                                              ),
                                              child: Icon(
                                                Icons.directions_walk_rounded,
                                                size: 11,
                                                color: filled
                                                    ? const Color(0xFF181C21)
                                                    : Colors.white
                                                        .withValues(alpha: 0.8),
                                              ),
                                            );
                                          }),
                                        ),
                                        const SizedBox(height: 8),
                                        Text(
                                          remainingToNext == 0
                                              ? 'Next badge unlocked!'
                                              : '$remainingToNext more to unlock next badge',
                                          style: GoogleFonts.urbanist(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white
                                                .withValues(alpha: 0.88),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Image.asset(
                                    AppAssets.onboarding4Badge,
                                    width: 82,
                                    height: 82,
                                    fit: BoxFit.contain,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  _ChampionStatTile(
                                    count: '$resoldCount',
                                    label: 'Resold',
                                  ),
                                  const SizedBox(width: 8),
                                  _ChampionStatTile(
                                    count: '$donatedCount',
                                    label: 'Donated',
                                  ),
                                  const SizedBox(width: 8),
                                  _ChampionStatTile(
                                    count: '$recycledCount',
                                    label: 'Recycled',
                                  ),
                                  const SizedBox(width: 8),
                                  _ChampionStatTile(
                                    count: '$repairedCount',
                                    label: 'Repaired',
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        // Your Impact
                        Text(
                          'Your Impact',
                          style: GoogleFonts.instrumentSans(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF181C21),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.04),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              _ImpactRow(
                                icon: Icons.directions_walk_rounded,
                                label: 'Kept in circulation',
                                value: '$pairCount',
                                unit: 'pairs',
                              ),
                              const Divider(
                                height: 1,
                                color: Color(0xFFF0F2F7),
                              ),
                              _ImpactRow(
                                icon: Icons.eco_outlined,
                                label: 'Miles of Life Extended',
                                value: '$milesExtended',
                                unit: 'mi',
                              ),
                              const Divider(
                                height: 1,
                                color: Color(0xFFF0F2F7),
                              ),
                              _ImpactRow(
                                icon: Icons.payments_outlined,
                                label: 'Est. resale value',
                                value: '\$$estimatedResale',
                                unit: '',
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 22),

                        // Badges Header (with working View All >)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Badges',
                              style: GoogleFonts.instrumentSans(
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF181C21),
                              ),
                            ),
                            InkWell(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      AllBadgesScreen(pairCount: pairCount),
                                ),
                              ),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      'View All',
                                      style: GoogleFonts.urbanist(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF181C21),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      size: 18,
                                      color: Color(0xFF181C21),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // 4 Badges Row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: _kProfileBadges.map((b) {
                            final unlocked = pairCount >= b.requiredPairs;
                            return GestureDetector(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) =>
                                      AllBadgesScreen(pairCount: pairCount),
                                ),
                              ),
                              child: _BadgeItem(
                                asset: b.asset,
                                label: b.title,
                                isLocked: !unlocked,
                                fallbackNumber: b.fallbackNumber,
                              ),
                            );
                          }).toList(),
                        ),

                        const SizedBox(height: 24),

                        // Marketplace Listings Header (with working Manage >)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Flexible(
                              child: Text(
                                'Marketplace Listings',
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.instrumentSans(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xFF181C21),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            InkWell(
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const MyShoesScreen(),
                                ),
                              ),
                              borderRadius: BorderRadius.circular(8),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 4,
                                  vertical: 2,
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      'Manage',
                                      style: GoogleFonts.urbanist(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF181C21),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      size: 18,
                                      color: Color(0xFF181C21),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        if (listedShoes.isEmpty)
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              children: [
                                const Icon(
                                  Icons.storefront_outlined,
                                  size: 28,
                                  color: Color(0xFF606478),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'No marketplace listings yet',
                                  style: GoogleFonts.urbanist(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF181C21),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Shoes you choose to resell will appear here.',
                                  style: GoogleFonts.urbanist(
                                    fontSize: 13,
                                    color: const Color(0xFF606478),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          SizedBox(
                            height: 168,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: listedShoes.length,
                              separatorBuilder: (_, _) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (ctx, i) {
                                final shoe = listedShoes[i];
                                final isListed = shoe.actionTaken
                                    .toLowerCase()
                                    .contains('res');
                                return GestureDetector(
                                  onTap: () => Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ShoeProfileScreen(shoeId: shoe.id),
                                    ),
                                  ),
                                  child: _RealListingCard(
                                    shoe: shoe,
                                    status: isListed ? 'Listed' : 'Recommended',
                                  ),
                                );
                              },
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
    );
  }
}

/// Full Badges screen opened from `View All >` or tapping any badge.
class AllBadgesScreen extends StatelessWidget {
  final int pairCount;

  const AllBadgesScreen({super.key, required this.pairCount});

  @override
  Widget build(BuildContext context) {
    return SettingsPageScaffold(
      title: 'Badges',
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        itemCount: _kProfileBadges.length,
        separatorBuilder: (_, _) => const SizedBox(height: 12),
        itemBuilder: (ctx, i) {
          final b = _kProfileBadges[i];
          final unlocked = pairCount >= b.requiredPairs;
          final progress = (pairCount / b.requiredPairs).clamp(0.0, 1.0);
          return Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                _BadgeItem(
                  asset: b.asset,
                  label: '',
                  isLocked: !unlocked,
                  fallbackNumber: b.fallbackNumber,
                  showLabel: false,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              b.title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.urbanist(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF181C21),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: unlocked
                                  ? const Color(0xFFDCF2BB)
                                  : const Color(0xFFECEEF1),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              unlocked ? 'Unlocked' : 'Locked',
                              style: GoogleFonts.urbanist(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: unlocked
                                    ? const Color(0xFF284210)
                                    : const Color(0xFF505468),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        b.description,
                        style: GoogleFonts.urbanist(
                          fontSize: 13,
                          color: const Color(0xFF505468),
                        ),
                      ),
                      const SizedBox(height: 10),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(999),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 6,
                          backgroundColor: const Color(0xFFECEEF1),
                          valueColor: AlwaysStoppedAnimation<Color>(
                            unlocked
                                ? const Color(0xFF7AB52D)
                                : const Color(0xFF434AEF),
                          ),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${pairCount.clamp(0, b.requiredPairs)} / ${b.requiredPairs} pairs',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 11.5,
                          color: const Color(0xFF606478),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _ChampionStatTile extends StatelessWidget {
  final String count;
  final String label;

  const _ChampionStatTile({required this.count, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              count,
              style: GoogleFonts.instrumentSans(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: GoogleFonts.urbanist(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: Colors.white.withValues(alpha: 0.85),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ImpactRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final String unit;

  const _ImpactRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.unit,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: const BoxDecoration(
              color: Color(0xFFECF6DC),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: const Color(0xFF284210)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: GoogleFonts.urbanist(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF404356),
              ),
            ),
          ),
          Text(
            value,
            style: GoogleFonts.instrumentSans(
              fontSize: 20,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF181C21),
            ),
          ),
          if (unit.isNotEmpty) ...[
            const SizedBox(width: 4),
            Text(
              unit,
              style: GoogleFonts.urbanist(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF606478),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _BadgeItem extends StatelessWidget {
  final String asset;
  final String label;
  final bool isLocked;
  final String? fallbackNumber;
  final bool showLabel;

  const _BadgeItem({
    required this.asset,
    required this.label,
    this.isLocked = false,
    this.fallbackNumber,
    this.showLabel = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget img = Image.asset(
      asset,
      width: 70,
      height: 70,
      fit: BoxFit.contain,
      errorBuilder: (_, _, _) => Container(
        width: 66,
        height: 66,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2E5AA7), Color(0xFF1A3A73)],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFD8BE94), width: 2.5),
        ),
        child: Center(
          child: Text(
            fallbackNumber ?? '★',
            style: GoogleFonts.instrumentSans(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFDEDD8),
            ),
          ),
        ),
      ),
    );

    if (isLocked) {
      img = Opacity(opacity: 0.45, child: img);
    }

    if (!showLabel) return img;

    return SizedBox(
      width: 82,
      child: Column(
        children: [
          img,
          const SizedBox(height: 6),
          Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.urbanist(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF404356),
            ),
          ),
        ],
      ),
    );
  }
}

class _RealListingCard extends StatelessWidget {
  final ShoeCardModel shoe;
  final String status;

  const _RealListingCard({required this.shoe, required this.status});

  @override
  Widget build(BuildContext context) {
    final title = [
      shoe.brand,
      if (shoe.model != null && shoe.model!.isNotEmpty) shoe.model!,
    ].join(' · ');
    final price = shoe.resaleValueFormatted ?? 'Est. pending';

    return Container(
      width: 152,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFE5E7EB),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Stack(
                children: [
                  Center(
                    child: shoe.thumbnailUrl != null &&
                            shoe.thumbnailUrl!.isNotEmpty
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: Image.network(
                              shoe.thumbnailUrl!,
                              fit: BoxFit.cover,
                              width: double.infinity,
                              height: double.infinity,
                              errorBuilder: (_, _, _) => const Icon(
                                Icons.directions_run_rounded,
                                size: 32,
                                color: Color(0xFF606478),
                              ),
                            ),
                          )
                        : const Icon(
                            Icons.directions_run_rounded,
                            size: 32,
                            color: Color(0xFF606478),
                          ),
                  ),
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFDCF2BB),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        status,
                        style: GoogleFonts.urbanist(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF284210),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.urbanist(
              fontSize: 12.5,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF181C21),
            ),
          ),
          Text(
            price,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.urbanist(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: const Color(0xFF181C21),
            ),
          ),
        ],
      ),
    );
  }
}
