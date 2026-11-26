import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:earth_dna_mobile/providers/auth_provider.dart';
import 'package:earth_dna_mobile/screens/auth/auth_hub_screen.dart';
import 'package:earth_dna_mobile/screens/auth/entry_screen.dart';
import 'package:earth_dna_mobile/screens/auth/login_screen.dart';
import 'package:earth_dna_mobile/screens/auth/register_screen.dart';
import 'package:earth_dna_mobile/screens/auth/social_username_screen.dart';

void main() {
  testWidgets('LoginScreen renders Forgot password link and opens reset modal',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MaterialApp(
          home: LoginScreen(),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Welcome back.'), findsOneWidget);
    expect(find.text('Username or email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);

    final forgotBtn = find.text('Forgot password?');
    expect(forgotBtn, findsOneWidget);

    await tester.tap(forgotBtn);
    await tester.pumpAndSettle();

    expect(find.text('Reset Password'), findsOneWidget);
    expect(find.text('Send Reset Link'), findsOneWidget);
  });

  testWidgets('AuthHubScreen, RegisterScreen, SocialUsernameScreen, EntryScreen render cleanly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MaterialApp(home: AuthHubScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('Your Journey\nStarts Here.'), findsOneWidget);
    expect(find.text('Continue with Email'), findsOneWidget);
    expect(find.text('Continue as a guest'), findsOneWidget);

    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(),
        child: const MaterialApp(home: RegisterScreen()),
      ),
    );
    await tester.pump();
    expect(find.text('Your next step\nstarts here.'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: SocialUsernameScreen()),
    );
    await tester.pump();
    expect(find.text('One Last Thing...'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(home: EntryScreen()),
    );
    await tester.pump();
    expect(find.text('Where Would You\nLike to Begin?'), findsOneWidget);
    expect(find.text('Start My First Scan'), findsOneWidget);
    expect(find.text('Explore the App'), findsOneWidget);
  });
}
