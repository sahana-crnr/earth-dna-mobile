import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:earth_dna_mobile/screens/auth/welcome_screen.dart';

void main() {
  testWidgets('WelcomeScreen renders 4 redesigned onboarding slides',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: WelcomeScreen(),
      ),
    );
    await tester.pump();

    // Slide 1: Every Shoe Has a Story
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Every Shoe\nHas a Story'), findsOneWidget);
    expect(find.text('Top'), findsOneWidget);
    expect(find.text('Left'), findsOneWidget);
    expect(find.text('Right'), findsOneWidget);
    expect(find.text('Sole'), findsOneWidget);

    // Advance to Slide 2: Know Your ShoeDNA
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Know Your\nShoeDNA'), findsOneWidget);
    expect(find.text('SHOEDNA™ SCAN'), findsOneWidget);
    expect(find.text('EVA Foam'), findsOneWidget);
    expect(find.text('Leather'), findsOneWidget);
    expect(find.text('Natural Rubber'), findsOneWidget);

    // Advance to Slide 3: The Next Chapter Is Yours
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pumpAndSettle();
    expect(find.text('The Next Chapter\nIs Yours'), findsOneWidget);
    expect(find.text('Lightly Used'), findsOneWidget);
    expect(find.text('\$64'), findsOneWidget);
    expect(find.text('Donate'), findsOneWidget);
    expect(find.text('Repair'), findsOneWidget);
    expect(find.text('Recycle'), findsOneWidget);

    // Advance to Slide 4: Make Your Impact Visible
    await tester.tap(find.byIcon(Icons.chevron_right_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Make Your\nImpact Visible'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);
    expect(find.text('Skip'), findsNothing);
    expect(find.text('12,480 '), findsOneWidget);
  });
}
