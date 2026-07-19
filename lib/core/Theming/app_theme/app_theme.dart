import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/Theming/app_text_styles/text_styles.dart';
import 'package:loop_in/core/Theming/app_text_styles/text_styles_theme_extension.dart';

import '../app_colors/app_colors.dart';
import '../app_colors/app_colors_theme_extension.dart';

class AppThemes {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,

      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: const IconThemeData(color: AppColors.textPrimary),
        titleTextStyle: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 0,
        ),
      ),
      iconTheme: IconThemeData(color: AppColors.textPrimary, size: 24),
      cardTheme: CardThemeData(
        color: AppColors.lightCardsBack,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: AppColors.border),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.lightCardsBack,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
        ),
        contentPadding: REdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.lightCardsBack,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),

      extensions: [
        CustomColorsExtension(
          primary: AppColors.primary,
          secondary: AppColors.secondary,
          lightBackground: AppColors.lightBackground,
          lightCardsBack: AppColors.lightCardsBack,
          textPrimary: AppColors.textPrimary,
          textSecondary: AppColors.textSecondary,
          border: AppColors.border,
          darkBackground: AppColors.darkBackground,
          darkSurface: AppColors.darkSurface,
          textPrimaryDark: AppColors.textPrimaryDark,
          textSecondaryDark: AppColors.textSecondaryDark,
          borderDark: AppColors.borderDark,
        ),
        CustomTextStylesExtension(font32BlueBold: TextStyles.font32BlueBold, font14GrayRegular:TextStyles.font14GrayNormal)
      ],
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(useMaterial3: true, brightness: Brightness.dark);
  }
}
