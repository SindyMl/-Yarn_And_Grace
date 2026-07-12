import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yarn_and_grace/main.dart';

void main() {
  testWidgets('Yarn & Grace bottom navigation smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const YarnGraceApp());

    // Verify that the app title "Yarn & Grace" is present
    expect(find.text('Yarn & Grace'), findsOneWidget);

    // Verify that we start on the Home Screen (check for specific home screen text)
    expect(find.text('Welcome Back, Sister'), findsOneWidget);
    expect(find.text('Double Crochet Stitch (dc)'), findsOneWidget);

    // Find the bottom navigation bar and tap on the second tab "Stitch Library"
    final stitchLibraryTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Stitch Library'),
    );
    expect(stitchLibraryTab, findsOneWidget);
    await tester.tap(stitchLibraryTab);
    await tester.pumpAndSettle();

    // Verify that we are on the Stitch Library Screen
    expect(find.text('Chain Stitch (ch)'), findsOneWidget);

    // Tap on the Profile tab
    final profileTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Profile'),
    );
    expect(profileTab, findsOneWidget);
    await tester.tap(profileTab);
    await tester.pumpAndSettle();

    // Verify that we are on the Profile Screen
    expect(find.text('Sister Sarah'), findsOneWidget);
    expect(find.text('Dark Mode'), findsOneWidget);
  });
}
