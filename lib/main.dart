import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/theme.dart';
import 'screens/main_navigation_screen.dart';
import 'services/app_state.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const YarnGraceApp());
}

class YarnGraceApp extends StatelessWidget {
  const YarnGraceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => AppState(),
      child: Consumer<AppState>(
        builder: (context, appState, child) {
          return MaterialApp(
            title: 'Yarn & Grace',
            debugShowCheckedModeBanner: false,
            theme: YarnGraceTheme.lightTheme,
            darkTheme: YarnGraceTheme.darkTheme,
            themeMode: appState.themeMode,
            home: const MainNavigationScreen(),
          );
        },
      ),
    );
  }
}
