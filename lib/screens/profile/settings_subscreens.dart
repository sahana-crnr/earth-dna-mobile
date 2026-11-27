import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_assets.dart';
import '../../core/services/user_preferences_service.dart';
import '../../providers/auth_provider.dart';
import 'settings_widgets.dart';

// -----------------------------------------------------------------------------
// 1. Personal Info / Edit Profile (4086:2923) & Change Email (4086:3595)
// -----------------------------------------------------------------------------
class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  late final TextEditingController _nameController;
  late final TextEditingController _countryController;
  late final TextEditingController _zipController;
  late final TextEditingController _emailController;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final user = Provider.of<AuthProvider>(context, listen: false).currentUser;
    _nameController = TextEditingController(
      text: user?.fullName.isNotEmpty == true ? user!.fullName : 'John Doe',
    );
    _countryController = TextEditingController(
      text: user?.country?.isNotEmpty == true ? user!.country! : 'USA',
    );
    _zipController = TextEditingController(text: user?.zipCode ?? '');
    _emailController = TextEditingController(
      text: user?.email.isNotEmpty == true ? user!.email : 'john.doe@email.com',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _countryController.dispose();
    _zipController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    final auth = Provider.of<AuthProvider>(context, listen: false);
    final ok = await auth.updateProfile(
      fullName: _nameController.text.trim(),
      country: _countryController.text.trim(),
      zipCode: _zipController.text.trim(),
    );
    if (!mounted) return;
    setState(() => _isSaving = false);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          ok
              ? 'Personal info updated'
              : (auth.errorMessage ?? 'Could not update profile'),
        ),
      ),
    );
    if (ok) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageScaffold(
      title: 'Personal Info',
      bottomBar: SettingsLimeButton(
        label: _isSaving ? 'Saving...' : 'Save Changes',
        trailingIcon: _isSaving ? null : Icons.chevron_right_rounded,
        onPressed: _saveProfile,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          children: [
            ClipOval(
              child: Image.asset(
                AppAssets.avatar,
                width: 96,
                height: 96,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 96,
                  height: 96,
                  color: const Color(0xFFE2E8F0),
                  child: const Icon(Icons.person, size: 42),
                ),
              ),
            ),
            const SizedBox(height: 10),
            TextButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Photo picker opened')),
                );
              },
              child: Text(
                'Change Photo',
                style: GoogleFonts.urbanist(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: SettingsTokens.greenAccent,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SettingsLabeledField(
              label: 'Full Name',
              controller: _nameController,
              hint: 'Enter your full name',
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SettingsLabeledField(
                    label: 'Country',
                    controller: _countryController,
                    hint: 'USA',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SettingsLabeledField(
                    label: 'ZIP Code',
                    controller: _zipController,
                    hint: '02139',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SettingsLabeledField(
              label: 'Email Address',
              controller: _emailController,
              hint: 'john.doe@email.com',
              trailingLabel: GestureDetector(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ChangeEmailScreen(
                      currentEmail: _emailController.text.trim(),
                    ),
                  ),
                ),
                child: Text(
                  'Change',
                  style: GoogleFonts.urbanist(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                    color: SettingsTokens.greenAccent,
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

class ChangeEmailScreen extends StatefulWidget {
  final String currentEmail;

  const ChangeEmailScreen({super.key, required this.currentEmail});

  @override
  State<ChangeEmailScreen> createState() => _ChangeEmailScreenState();
}

class _ChangeEmailScreenState extends State<ChangeEmailScreen> {
  final _newEmailController = TextEditingController();

  @override
  void dispose() {
    _newEmailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageScaffold(
      title: 'Change email address',
      bottomBar: SettingsLimeButton(
        label: 'Send verification email',
        trailingIcon: Icons.chevron_right_rounded,
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Verification email sent')),
          );
          Navigator.of(context).pop();
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CURRENT EMAIL',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.bodyText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.currentEmail,
              style: GoogleFonts.urbanist(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 24),
            SettingsLabeledField(
              label: 'New email address',
              controller: _newEmailController,
              hint: 'Enter your new email address',
            ),
            const SizedBox(height: 24),
            Text(
              'Verification required',
              style: GoogleFonts.urbanist(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              "We'll send a verification link to your new email address before updating your account.",
              style: GoogleFonts.urbanist(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                height: 1.45,
                color: SettingsTokens.bodyText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 2. Addresses (4086:2965) & Add New Address (4086:3532)
// -----------------------------------------------------------------------------
class AddressesScreen extends StatefulWidget {
  const AddressesScreen({super.key});

  @override
  State<AddressesScreen> createState() => _AddressesScreenState();
}

class _AddressesScreenState extends State<AddressesScreen> {
  List<SavedAddress> _addresses = List.of(
    UserPreferencesService.defaultAddresses,
  );

  @override
  void initState() {
    super.initState();
    _loadAddresses();
  }

  Future<void> _loadAddresses() async {
    final loaded = await UserPreferencesService.getAddresses();
    if (mounted) setState(() => _addresses = loaded);
  }

  IconData _iconForLabel(String label) {
    final l = label.toLowerCase();
    if (l.contains('home')) return Icons.home_rounded;
    if (l.contains('work')) return Icons.store_rounded;
    return Icons.location_on_rounded;
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageScaffold(
      title: 'Addresses',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saved Addresses',
              style: GoogleFonts.urbanist(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Used for donation pickups and marketplace shipping.',
              style: GoogleFonts.urbanist(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.bodyText,
              ),
            ),
            const SizedBox(height: 16),
            for (final addr in _addresses) ...[
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: const BoxDecoration(
                        color: SettingsTokens.chipBg,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        _iconForLabel(addr.label),
                        size: 18,
                        color: SettingsTokens.darkText,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            addr.label,
                            style: GoogleFonts.urbanist(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: SettingsTokens.darkText,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${addr.line1}\n${addr.line2}',
                            style: GoogleFonts.urbanist(
                              fontSize: 14,
                              height: 1.4,
                              color: SettingsTokens.bodyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.edit_outlined,
                      size: 18,
                      color: SettingsTokens.bodyText,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 4),
            SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: SettingsTokens.darkText,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(100),
                  ),
                ),
                onPressed: () async {
                  final result = await Navigator.of(context).push<
                      ({String label, String line1, String line2})>(
                    MaterialPageRoute(
                      builder: (_) => const AddAddressScreen(),
                    ),
                  );
                  if (result != null) {
                    setState(() {
                      _addresses.add(
                        SavedAddress(
                          label: result.label,
                          line1: result.line1,
                          line2: result.line2,
                        ),
                      );
                    });
                    await UserPreferencesService.saveAddresses(_addresses);
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.add_rounded, size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Add New Address',
                      style: GoogleFonts.urbanist(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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

class AddAddressScreen extends StatefulWidget {
  const AddAddressScreen({super.key});

  @override
  State<AddAddressScreen> createState() => _AddAddressScreenState();
}

class _AddAddressScreenState extends State<AddAddressScreen> {
  final _streetController = TextEditingController();
  final _aptController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _zipController = TextEditingController();
  final _customLabelController = TextEditingController();
  int _selectedType = 0; // 0: Home, 1: Work, 2: Custom

  @override
  void dispose() {
    _streetController.dispose();
    _aptController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _zipController.dispose();
    _customLabelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const labels = ['Home', 'Work', 'Custom'];
    return SettingsPageScaffold(
      title: 'Add New Address',
      bottomBar: SettingsLimeButton(
        label: 'Save address',
        trailingIcon: Icons.chevron_right_rounded,
        onPressed: () {
          final label = _selectedType == 2 &&
                  _customLabelController.text.trim().isNotEmpty
              ? _customLabelController.text.trim()
              : labels[_selectedType];
          final street = _streetController.text.trim().isNotEmpty
              ? _streetController.text.trim()
              : '120 Newbury Street';
          final cityState =
              '${_cityController.text.trim().isNotEmpty ? _cityController.text.trim() : 'Boston'}, '
              '${_stateController.text.trim().isNotEmpty ? _stateController.text.trim() : 'MA'} '
              '${_zipController.text.trim().isNotEmpty ? _zipController.text.trim() : '02116'}';
          Navigator.of(context).pop((
            label: label,
            line1: street,
            line2: cityState,
          ));
        },
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Address details',
              style: GoogleFonts.urbanist(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              "Enter the address you'd like to save.",
              style: GoogleFonts.urbanist(
                fontSize: 12.5,
                color: SettingsTokens.bodyText,
              ),
            ),
            const SizedBox(height: 16),
            SettingsLabeledField(
              label: 'Street Address',
              controller: _streetController,
              hint: '123 Main Street',
            ),
            const SizedBox(height: 12),
            SettingsLabeledField(
              label: 'Apt, Suite, Floor (Optional)',
              controller: _aptController,
              hint: 'Apt 4B',
            ),
            const SizedBox(height: 12),
            SettingsLabeledField(
              label: 'City',
              controller: _cityController,
              hint: 'Cambridge',
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: SettingsLabeledField(
                    label: 'State',
                    controller: _stateController,
                    hint: 'MA',
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SettingsLabeledField(
                    label: 'ZIP Code',
                    controller: _zipController,
                    hint: '02139',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Save as',
              style: GoogleFonts.urbanist(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: List.generate(labels.length, (i) {
                final selected = _selectedType == i;
                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: i < 2 ? 8 : 0),
                    child: InkWell(
                      onTap: () => setState(() => _selectedType = i),
                      borderRadius: BorderRadius.circular(999),
                      child: Container(
                        height: 44,
                        decoration: BoxDecoration(
                          color: selected
                              ? const Color(0xFFF5FBEA)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(999),
                          border: Border.all(
                            color: selected
                                ? SettingsTokens.toggleGreen
                                : const Color(0xFFE5E8F0),
                          ),
                        ),
                        child: Center(
                          child: Text(
                            labels[i],
                            style: GoogleFonts.urbanist(
                              fontSize: 14,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.w500,
                              color: selected
                                  ? const Color(0xFF19290A)
                                  : SettingsTokens.darkText,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            if (_selectedType == 2) ...[
              const SizedBox(height: 14),
              SettingsLabeledField(
                label: 'Custom Label',
                controller: _customLabelController,
                hint: 'e.g. Studio',
              ),
              const SizedBox(height: 6),
              Text(
                "Use a name you'll recognize, like Gym or Studio.",
                style: GoogleFonts.urbanist(
                  fontSize: 12,
                  color: SettingsTokens.bodyText,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 3. Payouts (4086:2997)
// -----------------------------------------------------------------------------
class PayoutsScreen extends StatelessWidget {
  const PayoutsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final history = [
      ('Withdrawal to ••••4821', 'Oct 18, 2026', '\$35.00'),
      ('Withdrawal to ••••4821', 'Oct 04, 2026', '\$25.00'),
      ('Withdrawal to ••••4821', 'Sep 22, 2026', '\$30.00'),
    ];

    return SettingsPageScaffold(
      title: 'Payouts',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Available Balance Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'AVAILABLE BALANCE',
                    style: GoogleFonts.spaceGrotesk(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: SettingsTokens.greenAccent,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '\$55.00',
                    style: GoogleFonts.instrumentSans(
                      fontSize: 44,
                      fontWeight: FontWeight.w500,
                      color: SettingsTokens.darkText,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          '\$30.00 pending · clears Oct 30',
                          style: GoogleFonts.urbanist(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w500,
                            color: SettingsTokens.greenAccent,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: SettingsTokens.limeGreen,
                          foregroundColor: SettingsTokens.darkText,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Withdrawal initiated to ••••4821'),
                            ),
                          );
                        },
                        child: Text(
                          'Withdraw →',
                          style: GoogleFonts.urbanist(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Text(
              'Payout Method',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: const BoxDecoration(
                      color: SettingsTokens.chipBg,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.account_balance_rounded,
                      size: 20,
                      color: SettingsTokens.darkText,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Bank Account ••••4821',
                          style: GoogleFonts.urbanist(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        Text(
                          'Instant transfers enabled',
                          style: GoogleFonts.urbanist(
                            fontSize: 13,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Text(
                    'Change',
                    style: GoogleFonts.urbanist(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: SettingsTokens.greenAccent,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Text(
              'History',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: List.generate(history.length, (i) {
                  final row = history[i];
                  return Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    row.$1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.urbanist(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w600,
                                      color: SettingsTokens.darkText,
                                    ),
                                  ),
                                  Text(
                                    row.$2,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.urbanist(
                                      fontSize: 12.5,
                                      color: SettingsTokens.bodyText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              row.$3,
                              style: GoogleFonts.urbanist(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                color: SettingsTokens.darkText,
                              ),
                            ),
                          ],
                        ),
                      ),
                      if (i < history.length - 1)
                        const Divider(height: 1, color: Color(0xFFF0F2F7)),
                    ],
                  );
                }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 4. Tax Documents (4086:3026) & Donation Receipt (4086:3060)
// -----------------------------------------------------------------------------
class TaxDocumentsScreen extends StatefulWidget {
  const TaxDocumentsScreen({super.key});

  @override
  State<TaxDocumentsScreen> createState() => _TaxDocumentsScreenState();
}

class _TaxDocumentsScreenState extends State<TaxDocumentsScreen> {
  bool _shareDonorInfo = true;

  @override
  Widget build(BuildContext context) {
    final receipts = [
      ('Soles4Souls', 'On Running Cloudmonster 2', '\$29.00'),
      ('Soles4Souls', 'Nike Air Max 90', '\$32.00'),
      ('Soles4Souls', 'adidas Samba OG', '\$26.00'),
    ];

    return SettingsPageScaffold(
      title: 'Tax Documents',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '2026 DONATIONS',
                        style: GoogleFonts.spaceGrotesk(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: SettingsTokens.greenAccent,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF5FBEA),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          '3 RECEIPTS',
                          style: GoogleFonts.spaceGrotesk(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: SettingsTokens.greenAccent,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$87.00',
                    style: GoogleFonts.instrumentSans(
                      fontSize: 44,
                      fontWeight: FontWeight.w500,
                      color: SettingsTokens.darkText,
                    ),
                  ),
                  Text(
                    'Est. fair market value of donated shoes',
                    style: GoogleFonts.urbanist(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: SettingsTokens.greenAccent,
                    ),
                  ),
                  const SizedBox(height: 16),
                  SettingsLimeButton(
                    label: 'Download Year Summary (PDF)',
                    leadingIcon: Icons.description_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('2026 Tax Summary PDF downloaded'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
            Text(
              'Receipts',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: List.generate(receipts.length, (i) {
                  final r = receipts[i];
                  return Column(
                    children: [
                      ListTile(
                        title: Text(
                          r.$1,
                          style: GoogleFonts.urbanist(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        subtitle: Text(
                          r.$2,
                          style: GoogleFonts.urbanist(
                            fontSize: 13,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              r.$3,
                              style: GoogleFonts.urbanist(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: SettingsTokens.greenAccent,
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(
                              Icons.chevron_right_rounded,
                              size: 20,
                              color: SettingsTokens.bodyText,
                            ),
                          ],
                        ),
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => DonationReceiptScreen(
                              organization: r.$1,
                              itemDescription: r.$2,
                              value: r.$3,
                            ),
                          ),
                        ),
                      ),
                      if (i < receipts.length - 1)
                        const Divider(height: 1, color: Color(0xFFF0F2F7)),
                    ],
                  );
                }),
              ),
            ),

            const SizedBox(height: 24),
            Text(
              'Partner Receipts',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Share Donor Info With Partners',
                          style: GoogleFonts.urbanist(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Allows nonprofit partners to issue tax receipts automatically.',
                          style: GoogleFonts.urbanist(
                            fontSize: 13,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: _shareDonorInfo,
                    activeThumbColor: Colors.white,
                    activeTrackColor: SettingsTokens.toggleGreen,
                    onChanged: (v) => setState(() => _shareDonorInfo = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: SettingsTokens.chipBg,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                'Some partners issue receipts on their own platform. Those receipts are linked here once the partner confirms your donation. Please consult your tax advisor.',
                style: GoogleFonts.urbanist(
                  fontSize: 13,
                  height: 1.4,
                  color: SettingsTokens.bodyText,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DonationReceiptScreen extends StatelessWidget {
  final String organization;
  final String itemDescription;
  final String value;

  const DonationReceiptScreen({
    super.key,
    required this.organization,
    required this.itemDescription,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final rows = [
      ('Donor Name', 'John Doe', false),
      ('Email Address', 'john.doe@email.com', false),
      ('Item Description', itemDescription, false),
      ('Est. Market Value', value, true),
      ('Organization', organization, false),
      ('EIN / Tax ID', '62-1703173', false),
      ('Status', '501(c)(3) Nonprofit', true),
    ];

    return SettingsPageScaffold(
      title: 'Donation Receipt',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE9F6D1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'S.H.O.E.S.',
                      style: GoogleFonts.instrumentSans(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: SettingsTokens.darkText,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Tax Donation Receipt',
                    style: GoogleFonts.urbanist(
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                      color: SettingsTokens.darkText,
                    ),
                  ),
                  Text(
                    'Official 501(c)(3) Donation Confirmation',
                    style: GoogleFonts.urbanist(
                      fontSize: 13,
                      color: SettingsTokens.bodyText,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1, color: SettingsTokens.chipBg),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'RECEIPT NUMBER',
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 11,
                              color: SettingsTokens.bodyText,
                            ),
                          ),
                          Text(
                            'ED-2026-0419',
                            style: GoogleFonts.urbanist(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: SettingsTokens.darkText,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            'DATE',
                            style: GoogleFonts.spaceGrotesk(
                              fontSize: 11,
                              color: SettingsTokens.bodyText,
                            ),
                          ),
                          Text(
                            'Oct 24, 2026',
                            style: GoogleFonts.urbanist(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: SettingsTokens.darkText,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(height: 1, color: SettingsTokens.chipBg),
                  const SizedBox(height: 14),
                  for (final r in rows) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          r.$1,
                          style: GoogleFonts.urbanist(
                            fontSize: 14,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Flexible(
                          child: Text(
                            r.$2,
                            textAlign: TextAlign.right,
                            style: GoogleFonts.urbanist(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                              color: r.$3
                                  ? SettingsTokens.greenAccent
                                  : SettingsTokens.darkText,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: SettingsLimeButton(
                    label: 'Download PDF',
                    leadingIcon: Icons.download_rounded,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Receipt PDF saved')),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 54,
                  height: 54,
                  decoration: const BoxDecoration(
                    color: SettingsTokens.chipBg,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    icon: const Icon(
                      Icons.share_rounded,
                      color: SettingsTokens.darkText,
                    ),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 5. Notifications (4086:3088)
// -----------------------------------------------------------------------------
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _pickups = true;
  bool _marketplace = true;
  bool _scanUpdates = true;
  bool _badges = true;
  bool _emailReceipts = true;
  bool _emailCommunity = false;

  @override
  Widget build(BuildContext context) {
    return SettingsPageScaffold(
      title: 'Notifications',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Push',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _toggleRow(
                    'Pickups & Drop-offs',
                    'Reminders for scheduled shoe pickups',
                    _pickups,
                    (v) => setState(() => _pickups = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Marketplace Activity',
                    'Offers, sales, and shipping updates',
                    _marketplace,
                    (v) => setState(() => _marketplace = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Scan & ShoeDNA Updates',
                    'When shoe identification finishes',
                    _scanUpdates,
                    (v) => setState(() => _scanUpdates = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Badges & Milestones',
                    'Circularity achievements and XP',
                    _badges,
                    (v) => setState(() => _badges = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Email',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  _toggleRow(
                    'Receipts',
                    'Donation confirmations & payout summaries',
                    _emailReceipts,
                    (v) => setState(() => _emailReceipts = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Community & Tips',
                    'Monthly sustainability impact stories',
                    _emailCommunity,
                    (v) => setState(() => _emailCommunity = v),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _toggleRow(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile(
      title: Text(
        title,
        style: GoogleFonts.urbanist(
          fontSize: 15.5,
          fontWeight: FontWeight.w600,
          color: SettingsTokens.darkText,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: GoogleFonts.urbanist(
          fontSize: 13,
          color: SettingsTokens.bodyText,
        ),
      ),
      value: value,
      activeThumbColor: Colors.white,
      activeTrackColor: SettingsTokens.toggleGreen,
      onChanged: onChanged,
    );
  }
}

// -----------------------------------------------------------------------------
// 6. Help & Support (4086:3106)
// -----------------------------------------------------------------------------
class HelpSupportScreen extends StatelessWidget {
  const HelpSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const topics = [
      'How ShoeDNA™ scanning works',
      'Condition grading & resale estimates',
      'Scheduling a donation pickup',
      'Payouts & tax receipts',
    ];

    return SettingsPageScaffold(
      title: 'Help & Support',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    size: 20,
                    color: Color(0xFF707985),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Search help articles',
                    style: GoogleFonts.urbanist(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF707985),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Popular Topics',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: List.generate(topics.length, (i) {
                  return Column(
                    children: [
                      ListTile(
                        title: Text(
                          topics[i],
                          style: GoogleFonts.urbanist(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        trailing: const Icon(
                          Icons.chevron_right_rounded,
                          size: 20,
                          color: SettingsTokens.bodyText,
                        ),
                        onTap: () {},
                      ),
                      if (i < topics.length - 1)
                        const Divider(height: 1, color: Color(0xFFF0F2F7)),
                    ],
                  );
                }),
              ),
            ),
            const SizedBox(height: 24),
            Text(
              'Contact Us',
              style: GoogleFonts.instrumentSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: const BoxDecoration(
                      color: Color(0xFFE9F6D1),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      size: 20,
                      color: SettingsTokens.greenAccent,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Chat With Us',
                          style: GoogleFonts.urbanist(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        Text(
                          'Typical reply in a few minutes',
                          style: GoogleFonts.urbanist(
                            fontSize: 13.5,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_right_rounded),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: const Icon(
                  Icons.flag_outlined,
                  color: SettingsTokens.darkText,
                ),
                title: Text(
                  'Report An Issue',
                  style: GoogleFonts.urbanist(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: SettingsTokens.darkText,
                  ),
                ),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: () {},
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: Text(
                'S.H.O.E.S. v1.0 · Terms · Privacy',
                style: GoogleFonts.urbanist(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xFF707985),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// 7. Connected Accounts (4086:3138)
// -----------------------------------------------------------------------------
class ConnectedAccountsScreen extends StatefulWidget {
  const ConnectedAccountsScreen({super.key});

  @override
  State<ConnectedAccountsScreen> createState() =>
      _ConnectedAccountsScreenState();
}

class _ConnectedAccountsScreenState extends State<ConnectedAccountsScreen> {
  Map<String, bool> _connected = {
    'Ebay': true,
    'Poshmark': false,
    'Depop': false,
  };

  @override
  void initState() {
    super.initState();
    _loadConnected();
  }

  Future<void> _loadConnected() async {
    final loaded = await UserPreferencesService.getConnectedAccounts();
    if (mounted) setState(() => _connected = loaded);
  }

  Future<void> _toggleAccount(String key, bool value) async {
    setState(() => _connected[key] = value);
    await UserPreferencesService.saveConnectedAccounts(_connected);
  }

  @override
  Widget build(BuildContext context) {
    return SettingsPageScaffold(
      title: 'Connected Accounts',
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (final entry in _connected.entries) ...[
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            entry.key,
                            style: GoogleFonts.urbanist(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            entry.value
                                ? 'Connected as johndoe88'
                                : 'Not connected',
                            style: GoogleFonts.urbanist(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: entry.value
                                  ? SettingsTokens.greenAccent
                                  : SettingsTokens.bodyText,
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 36,
                      child: entry.value
                          ? OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                foregroundColor: SettingsTokens.darkText,
                                side: const BorderSide(
                                  color: Color(0xFFD5DAE6),
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                              onPressed: () => _toggleAccount(entry.key, false),
                              child: Text(
                                'Disconnect',
                                style: GoogleFonts.urbanist(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            )
                          : ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: SettingsTokens.limeGreen,
                                foregroundColor: SettingsTokens.darkText,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(100),
                                ),
                              ),
                              onPressed: () => _toggleAccount(entry.key, true),
                              child: Text(
                                'Connect',
                                style: GoogleFonts.urbanist(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
            const SizedBox(height: 6),
            Text(
              'Manage or disconnect your linked accounts at any time. Permissions depend on each marketplace.',
              style: GoogleFonts.spaceGrotesk(
                fontSize: 12,
                color: const Color(0xFF505468),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
