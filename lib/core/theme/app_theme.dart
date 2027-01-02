import 'package:flowerly_app/core/theme/app_colors.dart';
import 'package:flowerly_app/core/theme/app_text_theme.dart';
import 'package:flutter/material.dart';

abstract final class AppTheme {
  AppTheme._();

  static final ThemeData lightTheme = ThemeData(
    primaryColor: AppColors.primaryColor,
    scaffoldBackgroundColor: AppColors.whiteColor,

    colorScheme: const ColorScheme.light(
      primary: AppColors.primaryColor,
      secondary: AppColors.lightPrimaryColor,
      surface: AppColors.whiteColor,
    ),

    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.whiteColor,
      elevation: 0,
      iconTheme: IconThemeData(color: AppColors.whiteColor),
      titleTextStyle: AppTextTheme.headline1,
    ),

    // Text Theme
    textTheme: const TextTheme(
      headlineSmall: AppTextTheme.headline2,
      titleLarge: AppTextTheme.headline1,
      bodyLarge: AppTextTheme.bodyText1,
      bodyMedium: AppTextTheme.bodyText2,
      labelLarge: AppTextTheme.buttonText,
    ),


    // TextFormField Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: false,

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 16,
      ),

      floatingLabelBehavior: FloatingLabelBehavior.always,

      labelStyle: AppTextTheme.label,

      hintStyle: AppTextTheme.inputHint,

      errorStyle: AppTextTheme.errorText,

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(
          color: AppColors.borderColor,
          width: 1,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(
          color: AppColors.primaryColor,
          width: 1.5,
        ),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(
          color: AppColors.errorColor,
          width: 1,
        ),
      ),

      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(4),
        borderSide: const BorderSide(
          color: AppColors.errorColor,
          width: 1.5,
        ),
      ),
    ),

    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryColor,
        foregroundColor: AppColors.whiteColor,
        disabledBackgroundColor: AppColors.black30Color,
        disabledForegroundColor: AppColors.whiteColor,

        minimumSize: const Size(double.infinity, 48),

        elevation: 0,

        textStyle: AppTextTheme.buttonText,

        shape: const StadiumBorder(),
      ),
    ),

    // Checkbox Theme
    checkboxTheme: CheckboxThemeData(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(2),
      ),
      side: const BorderSide(
        color: AppColors.darkGreyColor,
        width: 1.5,
      ),
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) {
          return AppColors.primaryColor;
        }
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(
        AppColors.whiteColor,
      ),
    ),

  );
}