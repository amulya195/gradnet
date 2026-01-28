import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/home_shell.dart';

void main() {
  runApp(const GradNetApp());
}

class GradNetApp extends StatefulWidget {
  const GradNetApp({super.key});

  @override
  State<GradNetApp> createState() => _GradNetAppState();
}

class _GradNetAppState extends State<GradNetApp> {
  ThemeMode themeMode = ThemeMode.light;
  bool loggedIn = false;

  void toggleTheme() {
    setState(() {
      themeMode =
          themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  void login() {
    setState(() => loggedIn = true);
  }

  void logout() {
    setState(() => loggedIn = false);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "GradNet",
      themeMode: themeMode,

      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF3B82F6), // YOUR BLUE
        scaffoldBackgroundColor: const Color(0xFFF4F6FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3B82F6),
          foregroundColor: Colors.white,
        ),
      ),

      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFF3B82F6),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0F172A),
          foregroundColor: Colors.white,
        ),
      ),

      home: loggedIn
          ? HomeShell(
              toggleTheme: toggleTheme,
              onLogout: logout,
            )
          : LoginScreen(
              toggleTheme: toggleTheme,
              onLoginSuccess: login,
            ),
    );
  }
}
