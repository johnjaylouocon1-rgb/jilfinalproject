// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // Ensure this is pointing to your HomeScreen
import 'screens/details_screen.dart';
import 'screens/settings_screen.dart';
import 'constants/app_colors.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Professional App',
      theme: ThemeData(
        primaryColor: AppColors.primary,
        hintColor: AppColors.accent,
        fontFamily: 'Roboto',
        textTheme: TextTheme(
          displayLarge: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          bodyLarge: TextStyle(fontSize: 16),
        ),
        colorScheme: ColorScheme(
          primary: AppColors.primary,
          secondary: AppColors.accent,
          surface: AppColors.background,
          background: AppColors.background,
          error: Colors.red,
          onPrimary: Colors.white,
          onSecondary: Colors.black,
          onSurface: Colors.black,
          onBackground: Colors.black,
          onError: Colors.white,
          brightness: Brightness.light,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => HomeScreen(),
        '/details': (context) => DetailsScreen(),
        '/settings': (context) => SettingsScreen(),
      },
    );
  }
}
