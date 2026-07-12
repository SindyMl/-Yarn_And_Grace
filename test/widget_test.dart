import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:yarn_and_grace/data/database_helper.dart';
import 'package:yarn_and_grace/main.dart';
import 'package:yarn_and_grace/models/stitch.dart';
import 'package:yarn_and_grace/models/pattern.dart';
import 'package:yarn_and_grace/models/user_progress.dart';

void main() {
  Directory? tempDir;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp();
    Hive.init(tempDir!.path);

    final stitchesBox = await Hive.openBox(DatabaseHelper.stitchesBoxName);
    final patternsBox = await Hive.openBox(DatabaseHelper.patternsBoxName);
    await Hive.openBox(DatabaseHelper.yarnTypesBoxName);
    final progressBox = await Hive.openBox(DatabaseHelper.progressBoxName);

    // Populate with minimal test data so UI doesn't crash
    await stitchesBox.add(Stitch(
      name: 'Chain Stitch (ch)',
      difficulty: 'Beginner',
      category: 'Basics',
      steps: ['Test step 1'],
      mediaReferences: [],
    ).toMap());

    await stitchesBox.add(Stitch(
      name: 'Double Crochet Stitch (dc)',
      difficulty: 'Intermediate',
      category: 'Basics',
      steps: ['Test step 1'],
      mediaReferences: [],
    ).toMap());

    await patternsBox.add(Pattern(
      name: 'Meadow Mist Jersey',
      category: 'Garment (Jersey)',
      difficulty: 'Intermediate',
      timeEstimate: '12-15 hours',
      yarnRequirements: 'Cotton',
      instructions: ['Step 1'],
    ).toMap());

    await progressBox.put('current', UserProgress(
      completedStitches: ['Chain Stitch (ch)'],
      savedPatterns: ['Meadow Mist Jersey'],
      currentLesson: 'Chain Stitch (ch)',
    ).toMap());
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir != null && await tempDir!.exists()) {
      await tempDir!.delete(recursive: true);
    }
  });

  testWidgets('Yarn & Grace bottom navigation smoke test with Hive data', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const YarnGraceApp());
    await tester.pumpAndSettle();

    // Verify that the app title "Yarn & Grace" is present
    expect(find.text('Yarn & Grace'), findsOneWidget);

    // Verify that we start on the Home Screen (check for specific home screen text)
    expect(find.text('Welcome Back, Sister'), findsOneWidget);
    expect(find.text('Chain Stitch (ch)'), findsAtLeast(1));

    // Find the bottom navigation bar and tap on the second tab "Stitch Library"
    final stitchLibraryTab = find.descendant(
      of: find.byType(BottomNavigationBar),
      matching: find.text('Stitch Library'),
    );
    expect(stitchLibraryTab, findsOneWidget);
    await tester.tap(stitchLibraryTab);
    await tester.pumpAndSettle();

    // Verify that we are on the Stitch Library Screen and showing our custom local stitches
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
