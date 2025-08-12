import 'package:flutter/material.dart';
import 'package:patunganapp/theme.dart';
import 'package:patunganapp/screens/onboarding_screen.dart';

void main() {
  runApp(const PatunganApp());
}

class PatunganApp extends StatelessWidget {
  const PatunganApp({super.key});
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PatunganApp',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.system,
      home: const OnboardingScreen(),
    );
  }
}
