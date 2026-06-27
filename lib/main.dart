import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/fitness_app_state.dart';
import 'theme/app_theme.dart';
import 'screens/login_screen.dart';
import 'screens/main_navigation_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => FitnessAppState(),
      child: const NextLevelFitnessApp(),
    ),
  );
}

class NextLevelFitnessApp extends StatelessWidget {
  const NextLevelFitnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    final state = Provider.of<FitnessAppState>(context);

    return MaterialApp(
      title: 'Next Level Fitness',
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark, // Force dark mode as specified by design doc
      debugShowCheckedModeBanner: false,
      home: state.isAuthenticated 
          ? const MainNavigationScreen() 
          : const LoginScreen(),
    );
  }
}
