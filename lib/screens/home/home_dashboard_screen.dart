import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_assets.dart';
import '../../core/constants/app_colors.dart';
import '../../models/catalog_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/shoes_provider.dart';
import '../../widgets/condition_badge.dart';
import '../donation/donation_flow_sheet.dart';
import '../profile/profile_screen.dart';
import '../scan/camera_capture_screen.dart';
import '../shoes/shoe_profile_screen.dart';

class HomeDashboardScreen extends StatelessWidget {
  const HomeDashboardScreen({
    super.key,
    this.onMarketplaceTap,
    this.onViewAllTap,
  });

  final VoidCallback? onMarketplaceTap;
  final VoidCallback? onViewAllTap;

  @override
  Widget build(BuildContext context) {
    final shoesProvider = Provider.of<ShoesProvider>(context);
    final shoes = shoesProvider.shoes;
    final authProvider = Provider.of<AuthProvider>(context);
    final user = authProvider.currentUser;

    final topInset = (MediaQuery.paddingOf(context).top - 22).clamp(12.0, 28.0);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: Scaffold(
        backgroundColor: const Color(0xFFFAFAFA),
        body: SafeArea(
          top: false,
          child: Center(
            child: SizedBox(
              width: MediaQuery.of(context).size.width.clamp(0.0, 430.0),
              child: RefreshIndicator(
                onRefresh: () => shoesProvider.fetchShoesAndSummary(),
                color: AppColors.primaryGreenDark,
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: EdgeInsets.only(
                    left: 20,
                    right: 20,
                    top: topInset,
                    bottom: 110,
                  ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Top Header: S.H.O.E.S. + Profile Avatar
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Text(
                            'S.H.O.E.S.',
                            style: GoogleFonts.instrumentSans(
                              color: AppColors.textLightPrimary,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.0,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Semantics(
                          button: true,
                          label: 'User profile and account settings',
                          child: GestureDetector(
                            onTap: () {
                              Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const ProfileScreen(),
                                ),
                              );
                            },
                            child: Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFFE2E8F0),
                                border: Border.all(
                                  color: authProvider.isAuthenticated
                                      ? AppColors.buttonLime
                                      : AppColors.cardLightBorder,
                                  width: 2.0,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.05),
                                    blurRadius: 8,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: ClipOval(
                                child: Image.asset(
                                  AppAssets.avatar,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => Center(
                                    child: Text(
                                      user?.fullName.isNotEmpty == true
                                          ? user!.fullName[0].toUpperCase()
                                          : 'G',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16,
                                        color: Color(0xFF2D2C72),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // 4 Action Icons: Repair, Donate, Recycle, Resale (Figma PNG assets)
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: SizedBox(
                        width: 350,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildActionIcon('Repair', AppAssets.actionRepair),
                            _buildActionIcon(
                              'Donate',
                              AppAssets.actionDonate,
                              onTap: () => DonationFlowSheet.show(context),
                            ),
                            _buildActionIcon('Recycle', AppAssets.actionRecycle),
                            _buildActionIcon('Resale', AppAssets.actionResale),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),

                // "Your Recent Scans" Section Header
                _buildSectionHeader(
                  title: 'Your Recent Scans',
                  svgAsset: AppAssets.conditionShoes,
                  trailing: shoes.isNotEmpty && onViewAllTap != null
                      ? GestureDetector(
                          onTap: onViewAllTap,
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'View All',
                                style: TextStyle(
                                  color: Color(0xFF586B4D),
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.chevron_right,
                                size: 16,
                                color: Color(0xFF586B4D),
                              ),
                            ],
                          ),
                        )
                      : null,
                ),
                const SizedBox(height: 16),

                // Scans Content: Empty State Banner vs Horizontal Recent Scans List
                if (shoes.isEmpty && shoesProvider.isLoading)
                  const _HomeStatusCard(
                    icon: CircularProgressIndicator(),
                    title: 'Loading your shoes',
                    message: 'Your recent scans will appear here.',
                  )
                else if (shoes.isEmpty && shoesProvider.errorMessage != null)
                  _HomeStatusCard(
                    icon: const Icon(Icons.cloud_off_outlined),
                    title: 'Your scans could not load',
                    message: 'Check your connection and try again.',
                    action: TextButton(
                      onPressed: shoesProvider.fetchShoesAndSummary,
                      child: const Text('Try again'),
                    ),
                  )
                else if (shoes.isEmpty)
                  _buildFirstTimeBanner(context)
                else
                  SizedBox(
                    height: 236,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: shoes.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 14),
                      itemBuilder: (ctx, index) {
                        final shoe = shoes[index];
                        return _buildRecentScanCard(ctx, shoe);
                      },
                    ),
                  ),

                const SizedBox(height: 32),

                // "Marketplace" Section Header
                _buildSectionHeader(
                  title: 'Marketplace',
                  svgAsset: AppAssets.tag,
                  trailing: GestureDetector(
                    onTap: onMarketplaceTap,
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'Browse All',
                          style: TextStyle(
                            color: Color(0xFF586B4D),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(width: 4),
                        Icon(
                          Icons.chevron_right,
                          size: 16,
                          color: Color(0xFF586B4D),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Horizontal Marketplace Preview Cards (Live from Database / Catalog)
                Builder(
                  builder: (context) {
                    final liveItems = shoesProvider.marketplaceItems;
                    if (liveItems.isEmpty) {
                      return Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          vertical: 24,
                          horizontal: 16,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: const BoxDecoration(
                                color: AppColors.primaryGreenLight,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.storefront_outlined,
                                size: 24,
                                color: Color(0xFF1E392A),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'No listings available yet',
                              style: GoogleFonts.urbanist(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF0F172A),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Marketplace listings will appear here when available.',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.urbanist(
                                fontSize: 13,
                                color: const Color(0xFF64748B),
                              ),
                            ),
                          ],
                        ),
                      );
                    }
                    return SizedBox(
                      height: 235,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        clipBehavior: Clip.none,
                        itemCount: liveItems.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 14),
                        itemBuilder: (ctx, index) {
                          final item = liveItems[index];
                          return _buildMarketplaceCard(context, item);
                        },
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  ),
    ),
    );
  }


  // ─── Section Header (Capsule + Overlapping SVG Icon matching Figma) ────────
  Widget _buildSectionHeader({
    required String title,
    required String svgAsset,
    Widget? trailing,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 36,
                height: 36,
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      top: 0,
                      child: Container(
                        width: 12,
                        height: 36,
                        decoration: BoxDecoration(
                          color: const Color(0xFFC7D2FE), // Indigo/200
                          borderRadius: BorderRadius.circular(32.5),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 6,
                      top: 3,
                      child: AppAssets.svg(
                        svgAsset,
                        width: 30,
                        height: 30,
                        color: const Color(0xFF2D2C72), // Indigo/900
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  title,
                  style: GoogleFonts.spaceGrotesk(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF0F172A),
                    letterSpacing: 0.0,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
        if (trailing != null) ...[
          const SizedBox(width: 8),
          trailing,
        ],
      ],
    );
  }

  // ─── Marketplace Shoe Card (Live Catalog / Preview) ─────────────────────
  Widget _buildMarketplaceCard(
    BuildContext context,
    MarketplacePreviewItem item,
  ) {
    return GestureDetector(
      onTap: onMarketplaceTap,
      child: Container(
        width: 172,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppColors.cardLightBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(22),
              ),
              child: Container(
                height: 148,
                width: double.infinity,
                color: const Color(0xFFF8FAFC),
                child: item.imageUrl != null && item.imageUrl!.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: item.imageUrl!,
                        fit: BoxFit.cover,
                        placeholder: (_, _) => const Center(
                          child: SizedBox(
                            width: 24,
                            height: 24,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          ),
                        ),
                        errorWidget: (_, _, _) => Container(
                          color: const Color(0xFFF1F5F9),
                          child: const Center(
                            child: Icon(
                              Icons.shopping_bag_outlined,
                              size: 40,
                              color: Color(0xFF94A3B8),
                            ),
                          ),
                        ),
                      )
                    : item.asset != null
                        ? Image.asset(
                            item.asset!,
                            fit: BoxFit.cover,
                            errorBuilder: (_, _, _) => Container(
                              color: const Color(0xFFF1F5F9),
                              child: const Center(
                                child: Icon(
                                  Icons.shopping_bag_outlined,
                                  size: 40,
                                  color: Color(0xFF94A3B8),
                                ),
                              ),
                            ),
                          )
                        : Container(
                            color: const Color(0xFFF1F5F9),
                            child: const Center(
                              child: Icon(
                                Icons.shopping_bag_outlined,
                                size: 40,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    style: GoogleFonts.dmSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF0F172A),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.price,
                    style: GoogleFonts.dmSans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0F172A),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ─── 4 Action Icons (Figma assets) ──────────────────────────────────────────
  Widget _buildActionIcon(
    String label,
    String assetPath, {
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: AppColors.cardLightBorder),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Center(
              child: Image.asset(
                assetPath,
                width: 44,
                height: 44,
                fit: BoxFit.contain,
                errorBuilder: (_, _, _) => const Icon(
                  Icons.check_circle_outline,
                  size: 28,
                  color: Color(0xFF64748B),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1E293B),
            ),
          ),
        ],
      ),
    );
  }

  // ─── First Time Empty State Banner ─────────────────────────────────────────
  Widget _buildFirstTimeBanner(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF8D7), // Light lime green from Figma
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Got Shoes You Don't\nWear Anymore?",
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF0F172A),
                        height: 1.25,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'See what they could become next.',
                      style: TextStyle(fontSize: 14, color: Color(0xFF475569)),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 4,
                child: SizedBox(
                  height: 125,
                  child: Image.asset(
                    AppAssets.closetBanner,
                    fit: BoxFit.contain,
                    errorBuilder: (_, _, _) => const Icon(
                      Icons.door_sliding_outlined,
                      size: 60,
                      color: Color(0xFF84CC16),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.buttonLime,
                foregroundColor: Colors.black,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
              ),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => const CameraCaptureScreen(),
                  ),
                );
              },
              child: const FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  'Scan your first pair',
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ─── Recent Scan Card ──────────────────────────────────────────────────────
  Widget _buildRecentScanCard(BuildContext context, dynamic shoe) {
    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => ShoeProfileScreen(shoeId: shoe.id)),
        );
      },
      child: Container(
        width: 175,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image with Condition Badge in Top-Left
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(22),
                  ),
                  child: shoe.primaryPhotoUrl != null
                      ? Image.network(
                          shoe.primaryPhotoUrl!,
                          height: 130,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _buildShoePlaceholder(),
                        )
                      : _buildShoePlaceholder(),
                ),
                Positioned(
                  top: 10,
                  left: 10,
                  child: ConditionBadge(
                    code: shoe.conditionCode,
                    label: shoe.conditionLabel ?? 'Condition unavailable',
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 14.0,
                vertical: 10.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    shoe.brandName.isNotEmpty ? shoe.brandName : 'Brand unavailable',
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [shoe.model, shoe.color]
                            .whereType<String>()
                            .where((value) => value.isNotEmpty)
                            .join(' - ')
                            .isEmpty
                        ? 'Model details unavailable'
                        : [shoe.model, shoe.color]
                              .whereType<String>()
                              .where((value) => value.isNotEmpty)
                              .join(' - '),
                    style: const TextStyle(
                      color: Color(0xFF64748B),
                      fontSize: 11,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    shoe.resaleValueFormatted != null
                        ? 'Resell - ${shoe.resaleValueFormatted}'
                        : (shoe.recommendedAction != null
                            ? shoe.recommendedAction!
                            : 'Scan completed'),
                    style: const TextStyle(
                      color: Color(0xFF15803D),
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShoePlaceholder() {
    return Container(
      height: 125,
      width: double.infinity,
      color: const Color(0xFFF1F5F9),
      child: const Center(
        child: Icon(Icons.roller_skating, size: 48, color: Color(0xFF94A3B8)),
      ),
    );
  }
}

class _HomeStatusCard extends StatelessWidget {
  const _HomeStatusCard({
    required this.icon,
    required this.title,
    required this.message,
    this.action,
  });

  final Widget icon;
  final String title;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: AppColors.cardLightBorder),
      ),
      child: Row(
        children: [
          SizedBox(width: 28, height: 28, child: Center(child: icon)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(height: 4),
                Text(message, style: Theme.of(context).textTheme.bodyMedium),
                ?action,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
