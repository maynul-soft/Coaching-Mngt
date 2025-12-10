import 'package:flutter/material.dart';
import 'package:chemistry/app/customTheme/text_field_theme.dart';
import 'package:chemistry/app/utils/app_colors.dart';
import '../customTheme/elevated_button_theme_settings.dart';

class AppTheme {
  static ThemeData get lightThemeData{
   return ThemeData(
      canvasColor: Colors.white,
      colorScheme: ColorScheme.fromSwatch(
        primarySwatch: AppColors.themColor
      ),
      scaffoldBackgroundColor: const Color(0xFFEFEFEF),
      useMaterial3: true,
     inputDecorationTheme: TextFieldTheme.lightTheme,
     elevatedButtonTheme: ElevatedButtonThemeSettings.lightTheme
    );
  }
  static ThemeData get darkThemeData{
    return ThemeData(
      canvasColor: Colors.white,
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.white),
      scaffoldBackgroundColor: const Color(0xFFEFEFEF),
      useMaterial3: true,
    );
  }
}