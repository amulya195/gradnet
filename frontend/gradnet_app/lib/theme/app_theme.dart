import 'package:flutter/material.dart';

class AppTheme {
  static const Color blueJay = Color(0xFF2B547E);
  static const Color deepSeaBlue = Color(0xFF123456);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    primaryColor: blueJay,
    appBarTheme: const AppBarTheme(
      backgroundColor: deepSeaBlue,
      elevation: 0,
    ),
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.black,
      selectedItemColor: blueJay,
      unselectedItemColor: Colors.grey,
    ),
  );
}
