import 'package:flutter/material.dart';

class AppTheme {
  static final light = ThemeData(
    ////primarySwatch: Colors.black,
    brightness: Brightness.light,
    scaffoldBackgroundColor: Colors.grey[100],
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
  );

  static final dark = ThemeData(
   // primarySwatch: Colors.black,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      elevation: 2,
    ),
  );
}
