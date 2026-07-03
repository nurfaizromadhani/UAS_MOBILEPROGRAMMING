import 'package:flutter/material.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    primarySwatch: Colors.indigo,
    scaffoldBackgroundColor: Color(0xFFF5F7FA),

    appBarTheme: AppBarTheme(
      backgroundColor: Colors.indigo,
      centerTitle: true,
      elevation: 0,
    ),

    textTheme: TextTheme(
      bodyMedium: TextStyle(fontSize: 16),
    ),
  );
}