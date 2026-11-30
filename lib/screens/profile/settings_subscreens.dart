import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_assets.dart';
import '../../core/services/user_preferences_service.dart';
import '../../providers/auth_provider.dart';
import '../../providers/shoes_provider.dart';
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
        onPressed: _saveProfile,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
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
                  const SizedBox(height: 8),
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
                ],
              ),
            ),
            const SizedBox(height: 12),
            SettingsLabeledField(
              label: 'FULL NAME',
              controller: _nameController,
              hint: 'Enter your full name',
            ),
            const SizedBox(height: 16),
            SettingsLabeledField(
              label: 'ZIPCODE (OPTIONAL)',
              controller: _zipController,
              hint: '11100',
            ),
            const SizedBox(height: 6),
            Text(
              'Helps Us Recommend Nearby Donation And Recycling Options.',
              style: GoogleFonts.urbanist(
                fontSize: 12,
                color: SettingsTokens.bodyText,
              ),
            ),
            const SizedBox(height: 16),
            SettingsLabeledField(
              label: 'EMAIL',
              controller: _emailController,
              hint: 'john.doe@email.com',
              readOnly: true,
              suffix: GestureDetector(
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
                    fontSize: 14,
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
      title: 'Change Email Address',
      bottomBar: SettingsLimeButton(
        label: 'Send verification email',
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
              label: 'NEW EMAIL ADDRESS',
              controller: _newEmailController,
              hint: 'Enter new email address',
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
            if (_addresses.isEmpty) ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Text(
                      'No saved addresses yet',
                      style: GoogleFonts.urbanist(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: SettingsTokens.darkText,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Add a pickup or return address below.',
                      style: GoogleFonts.urbanist(
                        fontSize: 13,
                        color: SettingsTokens.bodyText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],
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
    const labels = ['Home', 'Custom'];
    return SettingsPageScaffold(
      title: 'Add New Address',
      bottomBar: SettingsLimeButton(
        label: 'Save address',
        onPressed: () {
          final label = _selectedType == 1 &&
                  _customLabelController.text.trim().isNotEmpty
              ? _customLabelController.text.trim()
              : labels[_selectedType];
          final street = _streetController.text.trim().isNotEmpty
              ? _streetController.text.trim()
              : '42 Prospect Street';
          final cityState =
              '${_cityController.text.trim().isNotEmpty ? _cityController.text.trim() : 'Cambridge'}, '
              '${_stateController.text.trim().isNotEmpty ? _stateController.text.trim() : 'MA'} '
              '${_zipController.text.trim().isNotEmpty ? _zipController.text.trim() : '02139'}';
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
              'Address Details',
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
              label: 'Street address',
              controller: _streetController,
              hint: '42 Prospect Street',
            ),
            const SizedBox(height: 12),
            SettingsLabeledField(
              label: 'Apartment, suite, etc. (optional)',
              controller: _aptController,
              hint: 'Add apartment or suite',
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
                    label: 'ZIP code',
                    controller: _zipController,
                    hint: '02139',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              'Save As',
              style: GoogleFonts.urbanist(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: SettingsTokens.darkText,
              ),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                _addressChip(
                  label: 'Home',
                  icon: Icons.home_rounded,
                  selected: _selectedType == 0,
                  onTap: () => setState(() => _selectedType = 0),
                ),
                const SizedBox(width: 10),
                _addressChip(
                  label: 'Custom',
                  icon: Icons.add_rounded,
                  selected: _selectedType == 1,
                  onTap: () => setState(() => _selectedType = 1),
                ),
              ],
            ),
            if (_selectedType == 1) ...[
              const SizedBox(height: 14),
              SettingsLabeledField(
                label: 'Custom address label',
                controller: _customLabelController,
                hint: "Parents' house",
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

  Widget _addressChip({
    required String label,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 18),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFF5FBEA) : Colors.white,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: selected
                ? SettingsTokens.toggleGreen
                : const Color(0xFFE5E8F0),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: selected
                  ? const Color(0xFF19290A)
                  : SettingsTokens.darkText,
            ),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.urbanist(
                fontSize: 14,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                color: selected
                    ? const Color(0xFF19290A)
                    : SettingsTokens.darkText,
              ),
            ),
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
    final shoes = Provider.of<ShoesProvider>(context).shoes;
    final resoldShoes = shoes
        .where((s) => s.actionTaken.toLowerCase().contains('res'))
        .toList();
    final pendingAmount = resoldShoes.fold<double>(0.0, (sum, s) {
      final minVal = s.resaleMin ?? s.resaleMax ?? 0.0;
      final maxVal = s.resaleMax ?? s.resaleMin ?? 0.0;
      return sum + ((minVal + maxVal) / 2.0);
    });
    const double availableBalance = 0.0;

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
                    '\$${availableBalance.toStringAsFixed(2)}',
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
                          pendingAmount > 0
                              ? '\$${pendingAmount.toStringAsFixed(2)} est. from ${resoldShoes.length} resold pair${resoldShoes.length == 1 ? '' : 's'}'
                              : '\$0.00 pending',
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
                              content: Text(
                                'No available balance to withdraw yet',
                              ),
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
                          'No payout method linked',
                          style: GoogleFonts.urbanist(
                            fontSize: 15.5,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        Text(
                          'Link a bank account to receive resale payouts',
                          style: GoogleFonts.urbanist(
                            fontSize: 13,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Bank account linking will be available when payouts launch',
                          ),
                        ),
                      );
                    },
                    child: Text(
                      'Link',
                      style: GoogleFonts.urbanist(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: SettingsTokens.greenAccent,
                      ),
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
              width: double.infinity,
              padding: resoldShoes.isEmpty
                  ? const EdgeInsets.symmetric(horizontal: 16, vertical: 24)
                  : EdgeInsets.zero,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: resoldShoes.isEmpty
                  ? Column(
                      children: [
                        Text(
                          'No payout history yet',
                          style: GoogleFonts.urbanist(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            color: SettingsTokens.darkText,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Completed resale payouts will appear here.',
                          style: GoogleFonts.urbanist(
                            fontSize: 13,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: List.generate(resoldShoes.length, (i) {
                        final shoe = resoldShoes[i];
                        return Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 14,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          '${shoe.brand} ${shoe.model}',
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.urbanist(
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                            color: SettingsTokens.darkText,
                                          ),
                                        ),
                                        Text(
                                          'Resale pending payout',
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
                                    shoe.resaleValueFormatted ?? '\$0.00',
                                    style: GoogleFonts.urbanist(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: SettingsTokens.darkText,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (i < resoldShoes.length - 1)
                              const Divider(
                                height: 1,
                                color: Color(0xFFF0F2F7),
                              ),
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
  void initState() {
    super.initState();
    _loadShareDonorInfo();
  }

  Future<void> _loadShareDonorInfo() async {
    final saved = await UserPreferencesService.getShareDonorInfo();
    if (mounted) {
      setState(() => _shareDonorInfo = saved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final shoes = Provider.of<ShoesProvider>(context).shoes;
    final donatedShoes = shoes
        .where((s) => s.actionTaken.toLowerCase().contains('donat'))
        .toList();
    final totalValue = donatedShoes.fold<double>(0.0, (sum, s) {
      final minVal = s.resaleMin ?? s.resaleMax ?? 0.0;
      final maxVal = s.resaleMax ?? s.resaleMin ?? 0.0;
      return sum + ((minVal + maxVal) / 2.0);
    });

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
                        '${DateTime.now().year} DONATIONS',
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
                          '${donatedShoes.length} ${donatedShoes.length == 1 ? 'RECEIPT' : 'RECEIPTS'}',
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
                    '\$${totalValue.toStringAsFixed(2)}',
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
                        SnackBar(
                          content: Text(
                            donatedShoes.isEmpty
                                ? 'No donation receipts to export yet'
                                : 'Tax summary prepared for ${donatedShoes.length} donation${donatedShoes.length == 1 ? '' : 's'}',
                          ),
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
              child: donatedShoes.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 24,
                      ),
                      child: Center(
                        child: Column(
                          children: [
                            Text(
                              'No donation receipts yet',
                              style: GoogleFonts.urbanist(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: SettingsTokens.darkText,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Donate a pair to generate your first tax receipt.',
                              style: GoogleFonts.urbanist(
                                fontSize: 13,
                                color: SettingsTokens.bodyText,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Column(
                      children: List.generate(donatedShoes.length, (i) {
                        final shoe = donatedShoes[i];
                        final itemDesc = '${shoe.brand} ${shoe.model}';
                        final value = shoe.resaleValueFormatted ?? '\$0.00';
                        return Column(
                          children: [
                            ListTile(
                              title: Text(
                                'Soles4Souls',
                                style: GoogleFonts.urbanist(
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w600,
                                  color: SettingsTokens.darkText,
                                ),
                              ),
                              subtitle: Text(
                                itemDesc,
                                style: GoogleFonts.urbanist(
                                  fontSize: 13,
                                  color: SettingsTokens.bodyText,
                                ),
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    value,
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
                                    organization: 'Soles4Souls',
                                    itemDescription: itemDesc,
                                    value: value,
                                  ),
                                ),
                              ),
                            ),
                            if (i < donatedShoes.length - 1)
                              const Divider(
                                height: 1,
                                color: Color(0xFFF0F2F7),
                              ),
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
                    onChanged: (v) {
                      setState(() => _shareDonorInfo = v);
                      UserPreferencesService.saveShareDonorInfo(v);
                    },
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
    final user = Provider.of<AuthProvider>(context).currentUser;
    final donorName = (user?.fullName.trim().isNotEmpty == true)
        ? user!.fullName
        : 'Member';
    final donorEmail = (user?.email.trim().isNotEmpty == true)
        ? user!.email
        : '—';

    final rows = [
      ('Donor Name', donorName, false),
      ('Email Address', donorEmail, false),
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
  bool _priceDrops = false;
  bool _badges = true;
  bool _emailReceipts = true;
  bool _earthDnaNews = true;

  @override
  void initState() {
    super.initState();
    _loadPrefs();
  }

  Future<void> _loadPrefs() async {
    final prefs = await UserPreferencesService.getNotificationPrefs();
    if (!mounted) return;
    setState(() {
      _pickups = prefs['pickups'] ?? true;
      _marketplace = prefs['marketplace'] ?? true;
      _priceDrops = prefs['price_drops'] ?? false;
      _badges = prefs['badges'] ?? true;
      _emailReceipts = prefs['email_receipts'] ?? true;
      _earthDnaNews = prefs['earthdna_news'] ?? true;
    });
  }

  Future<void> _updatePref(VoidCallback apply) async {
    setState(apply);
    await UserPreferencesService.saveNotificationPrefs({
      'pickups': _pickups,
      'marketplace': _marketplace,
      'price_drops': _priceDrops,
      'badges': _badges,
      'email_receipts': _emailReceipts,
      'earthdna_news': _earthDnaNews,
    });
  }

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
                    'Scheduling, driver updates and confirmations',
                    _pickups,
                    (v) => _updatePref(() => _pickups = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Marketplace Activity',
                    'Offers, messages and sold listings',
                    _marketplace,
                    (v) => _updatePref(() => _marketplace = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Price Drops',
                    'Shoes you saved in Marketplace',
                    _priceDrops,
                    (v) => _updatePref(() => _priceDrops = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'Badges & Impact',
                    'New badges and Ambassador milestones',
                    _badges,
                    (v) => _updatePref(() => _badges = v),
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
                    'Donation and tax receipts',
                    _emailReceipts,
                    (v) => _updatePref(() => _emailReceipts = v),
                  ),
                  const Divider(height: 1, color: Color(0xFFF0F2F7)),
                  _toggleRow(
                    'EarthDNA News',
                    'Initiatives and community updates',
                    _earthDnaNews,
                    (v) => _updatePref(() => _earthDnaNews = v),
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
class HelpSupportScreen extends StatefulWidget {
  const HelpSupportScreen({super.key});

  @override
  State<HelpSupportScreen> createState() => _HelpSupportScreenState();
}

class _HelpSupportScreenState extends State<HelpSupportScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _query = '';

  static const _articles = [
    (
      'How ShoeDNA™ scanning works',
      'Take clear photos of your shoes from the recommended angles. ShoeDNA™ identifies the brand, model, materials, and condition to suggest repair, resale, donation, or recycling.',
      Icons.qr_code_scanner_rounded,
    ),
    (
      'Donation pickups',
      'Choose Donate from a shoe profile or the Home quick actions, select a partner organization, and confirm your saved pickup address.',
      Icons.local_shipping_outlined,
    ),
    (
      'Selling on Marketplace',
      'List your shoes from your Shoe Profile with recommended resale pricing and track buyer offers and shipping updates.',
      Icons.local_offer_outlined,
    ),
    (
      'Payouts & fees',
      'Completed resale payouts appear in Payouts once your payout method is linked. Tax receipts for eligible 501(c)(3) donations are stored in Tax Documents.',
      Icons.credit_card_outlined,
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showArticle(String title, String body) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          title,
          style: GoogleFonts.instrumentSans(
            fontWeight: FontWeight.w600,
            color: SettingsTokens.darkText,
          ),
        ),
        content: Text(
          body,
          style: GoogleFonts.urbanist(
            fontSize: 14,
            height: 1.45,
            color: SettingsTokens.bodyText,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showSupportDialog({required bool isIssueReport}) {
    final controller = TextEditingController();
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          isIssueReport ? 'Report an Issue' : 'Contact Support',
          style: GoogleFonts.instrumentSans(
            fontWeight: FontWeight.w600,
            color: SettingsTokens.darkText,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isIssueReport
                  ? 'Describe the issue you encountered and we will look into it.'
                  : 'Send a message to our support team (support@earthdna.app).',
              style: GoogleFonts.urbanist(
                fontSize: 13.5,
                color: SettingsTokens.bodyText,
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              maxLines: 3,
              decoration: InputDecoration(
                hintText: isIssueReport
                    ? 'What happened?'
                    : 'How can we help?',
                border: const OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: SettingsTokens.limeGreen,
              foregroundColor: SettingsTokens.darkText,
              elevation: 0,
            ),
            onPressed: () {
              final text = controller.text.trim();
              if (text.isEmpty) return;
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isIssueReport
                        ? 'Issue report noted. Thank you!'
                        : 'Message received. Our team will reply by email.',
                  ),
                ),
              );
            },
            child: const Text('Send'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _articles
        : _articles
            .where((a) =>
                a.$1.toLowerCase().contains(q) ||
                a.$2.toLowerCase().contains(q))
            .toList();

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
                border: Border.all(color: const Color(0xFFE5E8F0)),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    size: 20,
                    color: Color(0xFF707985),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _query = v),
                      style: GoogleFonts.urbanist(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w500,
                        color: SettingsTokens.darkText,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search help articles',
                        hintStyle: GoogleFonts.urbanist(
                          fontSize: 15.5,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF707985),
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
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
              child: filtered.isEmpty
                  ? Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 20,
                      ),
                      child: Center(
                        child: Text(
                          'No matching help articles',
                          style: GoogleFonts.urbanist(
                            fontSize: 14,
                            color: SettingsTokens.bodyText,
                          ),
                        ),
                      ),
                    )
                  : Column(
                      children: List.generate(filtered.length, (i) {
                        final article = filtered[i];
                        return Column(
                          children: [
                            ListTile(
                              leading: Icon(
                                article.$3,
                                size: 20,
                                color: SettingsTokens.darkText,
                              ),
                              title: Text(
                                article.$1,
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
                              onTap: () => _showArticle(article.$1, article.$2),
                            ),
                            if (i < filtered.length - 1)
                              const Divider(
                                height: 1,
                                color: Color(0xFFF0F2F7),
                              ),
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
            Material(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              clipBehavior: Clip.antiAlias,
              child: InkWell(
                onTap: () => _showSupportDialog(isIssueReport: false),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        decoration: const BoxDecoration(
                          color: Color(0xFFE9F6D1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.mail_outline_rounded,
                          size: 20,
                          color: SettingsTokens.greenAccent,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Email Support',
                        style: GoogleFonts.urbanist(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: SettingsTokens.darkText,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Replies within 1 business day',
                        style: GoogleFonts.urbanist(
                          fontSize: 13.5,
                          color: SettingsTokens.bodyText,
                        ),
                      ),
                    ],
                  ),
                ),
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
                onTap: () => _showSupportDialog(isIssueReport: true),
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
