import 'package:flutter/material.dart';
import 'screens/main_screen.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/more_services_screen.dart';
import 'screens/onboarding_screen.dart'; // 

void main() {
  runApp(const BillMasterApp());
}

class BillMasterApp extends StatefulWidget {
  const BillMasterApp({super.key});

  @override
  State<BillMasterApp> createState() => _BillMasterAppState();
}

class _BillMasterAppState extends State<BillMasterApp> {
  ThemeMode _themeMode = ThemeMode.system;

  void _toggleTheme() {
    setState(() {
      _themeMode =
          _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BillMaster',
      debugShowCheckedModeBanner: false,
      themeMode: _themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.blueAccent,
        cardColor: Colors.grey[200],
        iconTheme: const IconThemeData(color: Colors.black87),
        textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.black87)),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0D0D0D),
        primaryColor: Colors.blueAccent,
        cardColor: const Color(0xFF1C1C1C),
        iconTheme: const IconThemeData(color: Colors.white),
        textTheme: const TextTheme(bodyMedium: TextStyle(color: Colors.white)),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0D0D0D),
          foregroundColor: Colors.white,
        ),
      ),

      // Start from splash
      initialRoute: "/splash",

      // Define all routes
      routes: {
        "/splash": (_) => const SplashScreen(),
        "/onboarding": (_) => const OnboardingScreen(),  // ⬅️ fix
        "/login": (_) => const LoginScreen(),
        "/signup": (_) => const SignupScreen(),
        "/main": (_) => MainScreen(
              onToggleTheme: _toggleTheme,
              isDarkMode: _themeMode == ThemeMode.dark,
            ),
        "/more": (_) => const MoreServicesScreen(),
      },
    );
  }
}
