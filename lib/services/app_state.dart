import 'package:flutter/material.dart';
import '../data/database_helper.dart';
import '../models/stitch.dart';
import '../models/pattern.dart';
import '../models/user_progress.dart';

class AppState extends ChangeNotifier {
  int _currentTabIndex = 0;
  ThemeMode _themeMode = ThemeMode.light;
  bool _leftHandedMode = false;

  List<Stitch> _stitches = [];
  List<Pattern> _patterns = [];
  UserProgress? _userProgress;

  int get currentTabIndex => _currentTabIndex;
  ThemeMode get themeMode => _themeMode;
  bool get leftHandedMode => _leftHandedMode;

  List<Stitch> get stitches => _stitches;
  List<Pattern> get patterns => _patterns;
  UserProgress? get userProgress => _userProgress;

  void setTabIndex(int index) {
    if (_currentTabIndex != index) {
      _currentTabIndex = index;
      notifyListeners();
    }
  }

  void toggleThemeMode() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setThemeMode(ThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
  }

  void toggleLeftHandedMode() {
    _leftHandedMode = !_leftHandedMode;
    notifyListeners();
  }

  // Local database interactions
  void loadData() {
    _stitches = DatabaseHelper.getStitches();
    _patterns = DatabaseHelper.getPatterns();
    _userProgress = DatabaseHelper.getProgress();
    notifyListeners();
  }

  Future<void> toggleSavePattern(String patternName) async {
    if (_userProgress == null) return;
    final saved = List<String>.from(_userProgress!.savedPatterns);
    if (saved.contains(patternName)) {
      saved.remove(patternName);
    } else {
      saved.add(patternName);
    }
    final newProgress = UserProgress(
      completedStitches: _userProgress!.completedStitches,
      savedPatterns: saved,
      currentLesson: _userProgress!.currentLesson,
    );
    await DatabaseHelper.saveProgress(newProgress);
    _userProgress = newProgress;
    notifyListeners();
  }

  Future<void> completeStitch(String stitchName) async {
    if (_userProgress == null) return;
    final completed = List<String>.from(_userProgress!.completedStitches);
    if (!completed.contains(stitchName)) {
      completed.add(stitchName);
    }
    final newProgress = UserProgress(
      completedStitches: completed,
      savedPatterns: _userProgress!.savedPatterns,
      currentLesson: _userProgress!.currentLesson,
    );
    await DatabaseHelper.saveProgress(newProgress);
    _userProgress = newProgress;
    notifyListeners();
  }

  Future<void> updateCurrentLesson(String lessonName) async {
    if (_userProgress == null) return;
    final newProgress = UserProgress(
      completedStitches: _userProgress!.completedStitches,
      savedPatterns: _userProgress!.savedPatterns,
      currentLesson: lessonName,
    );
    await DatabaseHelper.saveProgress(newProgress);
    _userProgress = newProgress;
    notifyListeners();
  }
}
