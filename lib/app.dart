// lib/app.dart
// BUG FIXED: Was sending users straight to DashboardScreen, bypassing SplashScreen.
//            Set home to SplashScreen which then navigates to Dashboard.

import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'screens/splash/splash_screen.dart';

class SmartInterestApp extends StatelessWidget {
  const SmartInterestApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SmartInterestX',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
