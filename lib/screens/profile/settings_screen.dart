import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../widgets/responsive_mobile_frame.dart';
import '../auth/auth_hub_screen.dart';

/// Matches Figma `Settings` (4086:2701) + confirmation sheets & sub-pages.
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
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 28),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: const Color(0xFFD1D5DB),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF181C21),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: GoogleFonts.urbanist(
                fontSize: 14.5,
                color: const Color(0xFF505468),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFC20E2F),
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
            const SizedBox(height: 10),
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(
                'Cancel',
                style: GoogleFonts.urbanist(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF505468),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, String title, String description) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => _SettingsDetailPage(
          title: title,
          description: description,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: ResponsiveMobileFrame(
          backgroundColor: const Color(0xFFF6F7FB),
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
                          color: Color(0xFF181C21),
                        ),
                        onPressed: () => Navigator.of(context).pop(),
                      ),
                    ),
                    Text(
                      'Settings',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF181C21),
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
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF181C21),
                        ),
                      ),
                      const SizedBox(height: 12),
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
                            _SettingsRow(
                              icon: Icons.person_rounded,
                              label: 'Personal Info',
                              onTap: () => Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (_) => const EditProfileScreen(),
                                ),
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.flag_rounded,
                              label: 'Account & Security',
                              onTap: () => _openDetail(
                                context,
                                'Account & Security',
                                'Manage your email address, password, and two-factor authentication.',
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.location_on_rounded,
                              label: 'Addresses',
                              onTap: () => _openDetail(
                                context,
                                'Addresses',
                                'Manage your shipping and pickup addresses for resale & donations.',
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.payments_rounded,
                              label: 'Payouts',
                              onTap: () => _openDetail(
                                context,
                                'Payouts',
                                'Connect a bank account or payout method for your shoe sales.',
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.description_rounded,
                              label: 'Tax Documents',
                              onTap: () => _openDetail(
                                context,
                                'Tax Documents',
                                'View and download annual donation receipts and resale tax forms.',
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.link_rounded,
                              label: 'Connected Accounts',
                              onTap: () => _openDetail(
                                context,
                                'Connected Accounts',
                                'Manage linked Apple and Google sign-in accounts.',
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.notifications_rounded,
                              label: 'Notifications',
                              onTap: () => _openDetail(
                                context,
                                'Notifications',
                                'Customize scan completion alerts, marketplace updates, and badge milestones.',
                              ),
                            ),
                            _divider(),
                            _SettingsRow(
                              icon: Icons.help_rounded,
                              label: 'Help & Support',
                              onTap: () => _openDetail(
                                context,
                                'Help & Support',
                                'Need assistance with a scan or payout? Reach out to EarthDNA Support.',
                              ),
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
                          backgroundColor: const Color(0xFFC20E2F),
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
                                'You can sign back in anytime to access your scanned shoes and ShoeDNA.',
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
                          title: 'Delete Account?',
                          message:
                              'This permanently deletes your profile, ShoeDNA scans, and marketplace history.',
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
                          color: const Color(0xFFC20E2F),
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
                  fontSize: 15.5,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF181C21),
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

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AuthProvider>(context, listen: false).currentUser;
    _nameController = TextEditingController(
      text: user?.fullName.isNotEmpty == true ? user!.fullName : 'John Doe',
    );
    _emailController = TextEditingController(
      text: user?.email.isNotEmpty == true ? user!.email : 'john@earthdna.org',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7FB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 28,
            color: Color(0xFF181C21),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Edit Profile',
          style: GoogleFonts.instrumentSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF181C21),
          ),
        ),
        centerTitle: true,
      ),
      body: ResponsiveMobileFrame(
        backgroundColor: const Color(0xFFF6F7FB),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Full Name',
                style: GoogleFonts.urbanist(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF181C21),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE2E6F0)),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Email Address',
                style: GoogleFonts.urbanist(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xFF181C21),
                ),
              ),
              const SizedBox(height: 6),
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: Color(0xFFE2E6F0)),
                  ),
                ),
              ),
              const Spacer(),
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
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Profile updated')),
                    );
                    Navigator.pop(context);
                  },
                  child: Text(
                    'Save Changes',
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
    );
  }
}

class _SettingsDetailPage extends StatelessWidget {
  final String title;
  final String description;

  const _SettingsDetailPage({
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF6F7FB),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.chevron_left_rounded,
            size: 28,
            color: Color(0xFF181C21),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          title,
          style: GoogleFonts.instrumentSans(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF181C21),
          ),
        ),
        centerTitle: true,
      ),
      body: ResponsiveMobileFrame(
        backgroundColor: const Color(0xFFF6F7FB),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              description,
              style: GoogleFonts.urbanist(
                fontSize: 15,
                height: 1.5,
                color: const Color(0xFF404356),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
