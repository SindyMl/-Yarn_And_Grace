import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'data/database_helper.dart';
import 'data/theme.dart';
import 'screens/main_navigation_screen.dart';
import 'services/app_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize local Hive database and seed with sample data
  await DatabaseHelper.initDatabase();

  runApp(const YarnGraceApp());
}

class YarnGraceApp extends StatelessWidget {
  const YarnGraceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) {
        final state = AppState();
        state.loadData(); // Load local storage content into state
        return state;
      },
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
