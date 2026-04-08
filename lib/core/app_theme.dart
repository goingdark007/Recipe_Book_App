import 'package:flutter/material.dart';
import 'package:of22_recipe_book_app/core/app_colors.dart';

class AppTheme {

  const AppTheme._();

  static ThemeData get theme => ThemeData(
    colorSchemeSeed: Colors.orange,
    scaffoldBackgroundColor: AppColors.surface,
    appBarTheme: appBarTheme
  );

  static AppBarTheme get appBarTheme => const AppBarTheme(
    backgroundColor: AppColors.surface,
  );



}