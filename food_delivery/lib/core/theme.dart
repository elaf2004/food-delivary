import 'package:flutter/material.dart';

ThemeData buildAppTheme() {
  const orange = Color(0xFFFF8A00);
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: orange),
    scaffoldBackgroundColor: const Color(0xFFF8F8F8),
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      elevation: 0,
      foregroundColor: Colors.black87,
    ),
    fontFamily: 'Roboto',
  );
}
