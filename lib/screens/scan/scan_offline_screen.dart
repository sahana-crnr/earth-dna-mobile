import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../widgets/responsive_mobile_frame.dart';

/// Matches Figma `Scan — Offline / No network` (4089:7635).
class ScanOfflineScreen extends StatelessWidget {
  final int analyzedCount;
  final int totalCount;
  final VoidCallback? onTryAgain;
  final VoidCallback? onReviewScans;

  const ScanOfflineScreen({
    super.key,
    this.analyzedCount = 3,
    this.totalCount = 4,
    this.onTryAgain,
    this.onReviewScans,
  });

  @override
  Widget build(BuildContext context) {
    final remaining = (totalCount - analyzedCount).clamp(0, totalCount);
    final progress = totalCount > 0 ? analyzedCount / totalCount : 0.0;

    return Scaffold(
      backgroundColor: const Color(0xFFEDF6DF),
      body: ResponsiveMobileFrame(
        backgroundColor: const Color(0xFFEDF6DF),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
            child: Column(
              children: [
                Expanded(
                  child: Center(
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 84,
                            height: 84,
                            decoration: const BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.wifi_off_rounded,
                              size: 38,
                              color: Color(0xFF3E5E1D),
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            "You're offline",
                            style: GoogleFonts.instrumentSans(
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF181C21),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Your shoe analysis is paused. Connect to Wi-Fi or mobile data, then try again.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.urbanist(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.45,
                              color: const Color(0xFF404356),
                            ),
                          ),
                          const SizedBox(height: 28),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 16,
                                  offset: const Offset(0, 6),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      width: 22,
                                      height: 22,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF3E5E1D),
                                        shape: BoxShape.circle,
                                      ),
                                      child: const Icon(
                                        Icons.check_rounded,
                                        size: 14,
                                        color: Colors.white,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        'Your Scan Photos Are Saved',
                                        style: GoogleFonts.urbanist(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF181C21),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 14),
                                Text(
                                  '$analyzedCount of $totalCount pairs analyzed · $remaining pair remaining',
                                  style: GoogleFonts.urbanist(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF505468),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(999),
                                  child: LinearProgressIndicator(
                                    value: progress,
                                    minHeight: 6,
                                    backgroundColor: const Color(0xFFE3F0CD),
                                    valueColor:
                                        const AlwaysStoppedAnimation<Color>(
                                          Color(0xFF324D16),
                                        ),
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  'No need to scan your shoes again.',
                                  style: GoogleFonts.urbanist(
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w500,
                                    color: const Color(0xFF505468),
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
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFB5E076),
                      foregroundColor: const Color(0xFF181C21),
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    onPressed: onTryAgain ?? () => Navigator.of(context).pop(),
                    child: Text(
                      'Try again',
                      style: GoogleFonts.urbanist(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.5),
                      foregroundColor: const Color(0xFF181C21),
                      side: const BorderSide(color: Color(0xFFD6E3C3)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(100),
                      ),
                    ),
                    onPressed:
                        onReviewScans ?? () => Navigator.of(context).pop(),
                    child: Text(
                      'Review scans',
                      style: GoogleFonts.urbanist(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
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
