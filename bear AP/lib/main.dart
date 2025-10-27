
import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const CryptoBearApp());
}

class CryptoBearApp extends StatelessWidget {
  const CryptoBearApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CryptoBear',
      theme: AppTheme.darkTheme,
      home: const SplashScreen(),
    );
  }
}
