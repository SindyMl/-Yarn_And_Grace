import 'package:flutter/material.dart';

class AppState extends ChangeNotifier {
  int _currentTabIndex = 0;
  ThemeMode _themeMode = ThemeMode.light;
  bool _leftHandedMode = false;

  int get currentTabIndex => _currentTabIndex;
  ThemeMode get themeMode => _themeMode;
  bool get leftHandedMode => _leftHandedMode;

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
}
