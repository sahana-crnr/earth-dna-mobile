import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:earth_dna_mobile/providers/auth_provider.dart';
import 'package:earth_dna_mobile/providers/shoes_provider.dart';
import 'package:earth_dna_mobile/screens/profile/profile_screen.dart';
import 'package:earth_dna_mobile/screens/profile/settings_screen.dart';
import 'package:earth_dna_mobile/screens/profile/settings_subscreens.dart';

void main() {
  testWidgets('All Profile & Settings sub-screens render cleanly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => ShoesProvider()),
        ],
        child: const MaterialApp(home: ProfileScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('No marketplace listings yet'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: AllBadgesScreen(pairCount: 1)),
    );
    await tester.pump();
    expect(find.text('Badges'), findsOneWidget);
    expect(find.text('Sole Saver'), findsOneWidget);
    expect(find.text('Unlocked'), findsOneWidget);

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

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ShoesProvider(),
        child: const MaterialApp(home: PayoutsScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('AVAILABLE BALANCE'), findsOneWidget);
    expect(find.text('\$0.00'), findsOneWidget);
    expect(find.text('No payout history yet'), findsOneWidget);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => ShoesProvider(),
        child: const MaterialApp(home: TaxDocumentsScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('${DateTime.now().year} DONATIONS'), findsOneWidget);
    expect(find.text('\$0.00'), findsOneWidget);
    expect(find.text('No donation receipts yet'), findsOneWidget);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MaterialApp(
          home: DonationReceiptScreen(
            organization: 'Soles4Souls',
            itemDescription: 'On Running Cloudmonster 2',
            value: '\$29.00',
          ),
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
