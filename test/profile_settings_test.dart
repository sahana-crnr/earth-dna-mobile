import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:earth_dna_mobile/providers/auth_provider.dart';
import 'package:earth_dna_mobile/screens/profile/settings_screen.dart';
import 'package:earth_dna_mobile/screens/profile/settings_subscreens.dart';

void main() {
  testWidgets('All Profile & Settings sub-screens render cleanly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MaterialApp(home: SettingsScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Personal Info'), findsOneWidget);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MaterialApp(home: EditProfileScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('Personal Info'), findsOneWidget);
    expect(find.text('Change Photo'), findsOneWidget);
    expect(find.text('Save Changes'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: AddressesScreen()));
    await tester.pump();
    expect(find.text('Saved Addresses'), findsOneWidget);
    expect(find.text('Add New Address'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: AddAddressScreen()));
    await tester.pump();
    expect(find.text('Add New Address'), findsOneWidget);
    expect(find.text('Save address'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: PayoutsScreen()));
    await tester.pump();
    expect(find.text('AVAILABLE BALANCE'), findsOneWidget);
    expect(find.text('\$55.00'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: TaxDocumentsScreen()));
    await tester.pump();
    expect(find.text('2026 DONATIONS'), findsOneWidget);
    expect(find.text('\$87.00'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(
        home: DonationReceiptScreen(
          organization: 'Soles4Souls',
          itemDescription: 'On Running Cloudmonster 2',
          value: '\$29.00',
        ),
      ),
    );
    await tester.pump();
    expect(find.text('Tax Donation Receipt'), findsOneWidget);
    expect(find.text('Download PDF'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: NotificationsScreen()));
    await tester.pump();
    expect(find.text('Pickups & Drop-offs'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: HelpSupportScreen()));
    await tester.pump();
    expect(find.text('Popular Topics'), findsOneWidget);

    await tester.pumpWidget(const MaterialApp(home: ConnectedAccountsScreen()));
    await tester.pump();
    expect(find.text('Ebay'), findsOneWidget);
    expect(find.text('Poshmark'), findsOneWidget);
  });
}
