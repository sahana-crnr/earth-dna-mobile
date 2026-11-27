import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/responsive_mobile_frame.dart';
import '../auth/auth_hub_screen.dart';
import 'settings_subscreens.dart';
import 'settings_widgets.dart';

/// Matches Figma `Settings` (4086:2701) + `Log Out Sheet` (4086:3186) & `Delete Account Sheet` (4086:3215).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  void _showConfirmSheet({
    required BuildContext context,
    required String title,
    required String message,
    required String confirmLabel,
    required VoidCallback onConfirm,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 430),
      builder: (ctx) => Container(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 46,
                height: 5,
                decoration: BoxDecoration(
                  color: SettingsTokens.darkText,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: GoogleFonts.urbanist(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              message,
              style: GoogleFonts.urbanist(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.bodyText,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: SettingsTokens.destructiveRed,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  onConfirm();
                },
                child: Text(
                  confirmLabel,
                  style: GoogleFonts.urbanist(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text(
                  'Cancel',
                  style: GoogleFonts.urbanist(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: SettingsTokens.darkText,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: SettingsTokens.bgColor,
      body: SafeArea(
        child: ResponsiveMobileFrame(
          backgroundColor: SettingsTokens.bgColor,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        icon: const Icon(
                          Icons.chevron_left_rounded,
                          size: 28,
                          color: SettingsTokens.titleColor,
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    Text(
                      'Settings',
                      style: GoogleFonts.urbanist(
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        color: SettingsTokens.titleColor,
                      ),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Account',
                        style: GoogleFonts.instrumentSans(
                          fontSize: 22,
                          fontWeight: FontWeight.w500,
                          color: SettingsTokens.darkText,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Column(
                          children: [
                            _SettingsRow(
                              icon: Icons.person_rounded,
                              label: 'Personal Info',
                              onTap: () =>
                                  _push(context, const EditProfileScreen()),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.location_on_rounded,
                              label: 'Addresses',
                              onTap: () =>
                                  _push(context, const AddressesScreen()),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.payments_rounded,
                              label: 'Payouts',
                              onTap: () =>
                                  _push(context, const PayoutsScreen()),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.description_rounded,
                              label: 'Tax Documents',
                              onTap: () =>
                                  _push(context, const TaxDocumentsScreen()),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.link_rounded,
                              label: 'Connected Accounts',
                              onTap: () => _push(
                                context,
                                const ConnectedAccountsScreen(),
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.notifications_rounded,
                              label: 'Notifications',
                              onTap: () => _push(
                                context,
                                const NotificationsScreen(),
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.help_rounded,
                              label: 'Help & Support',
                              onTap: () =>
                                  _push(context, const HelpSupportScreen()),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      height: 54,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SettingsTokens.destructiveRed,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(100),
                          ),
                        ),
                        onPressed: () {
                          _showConfirmSheet(
                            context: context,
                            title: 'Log Out?',
                            message:
                                'Your scans, listings and badges stay saved to your account.',
                            confirmLabel: 'Log Out',
                            onConfirm: () async {
                              await auth.logout();
                              if (!context.mounted) return;
                              Navigator.of(context).pushAndRemoveUntil(
                                MaterialPageRoute(
                                  builder: (_) => const AuthHubScreen(),
                                ),
                                (route) => false,
                              );
                            },
                          );
                        },
                        child: Text(
                          'Log Out',
                          style: GoogleFonts.urbanist(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    TextButton(
                      onPressed: () {
                        _showConfirmSheet(
                          context: context,
                          title: 'Delete your account?',
                          message:
                              'Deleting your account will permanently erase all your data. This action cannot be undone.',
                          confirmLabel: 'Delete Account',
                          onConfirm: () async {
                            await auth.logout();
                            if (!context.mounted) return;
                            Navigator.of(context).pushAndRemoveUntil(
                              MaterialPageRoute(
                                builder: (_) => const AuthHubScreen(),
                              ),
                              (route) => false,
                            );
                          },
                        );
                      },
                      child: Text(
                        'Delete Account',
                        style: GoogleFonts.urbanist(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFFDC2626),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _divider() => const Divider(height: 1, color: Color(0xFFF0F2F7));
}

class _SettingsRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _SettingsRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        child: Row(
          children: [
            Icon(icon, size: 20, color: const Color(0xFF404356)),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.urbanist(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: SettingsTokens.darkText,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: Color(0xFF505468),
            ),
          ],
        ),
      ),
    );
  }
}
