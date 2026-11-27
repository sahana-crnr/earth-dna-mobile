import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:earth_dna_mobile/providers/auth_provider.dart';
import 'package:earth_dna_mobile/providers/shoes_provider.dart';
import 'package:earth_dna_mobile/screens/home/home_dashboard_screen.dart';
import 'package:earth_dna_mobile/screens/profile/settings_screen.dart';
import 'package:earth_dna_mobile/screens/scan/scan_offline_screen.dart';

void main() {
  testWidgets('HomeDashboardScreen renders sections and opens ProfileScreen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => AuthProvider()),
          ChangeNotifierProvider(create: (_) => ShoesProvider()),
        ],
        child: const MaterialApp(
          home: HomeDashboardScreen(),
        ),
      ),
    );

    expect(find.text('S.H.O.E.S.'), findsOneWidget);
    expect(find.text('Your Recent Scans'), findsOneWidget);
    expect(find.text('Marketplace'), findsOneWidget);
    expect(find.text('Browse All'), findsOneWidget);

    // Profile Avatar tap opens ProfileScreen
    final avatarButton = find.bySemanticsLabel('User profile and account settings');
    expect(avatarButton, findsOneWidget);
    await tester.tap(avatarButton);
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Circular Champion'), findsWidgets);
    expect(find.text('Your Impact'), findsOneWidget);
    expect(find.text('Badges'), findsOneWidget);
  });

  testWidgets('SettingsScreen and ScanOfflineScreen render cleanly', (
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
    expect(find.text('Log Out'), findsOneWidget);
    expect(find.text('Delete Account'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: ScanOfflineScreen()),
    );
    await tester.pump();
    expect(find.text("You're offline"), findsOneWidget);
    expect(find.text('Your Scan Photos Are Saved'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(find.text('Review scans'), findsOneWidget);
  });
}
