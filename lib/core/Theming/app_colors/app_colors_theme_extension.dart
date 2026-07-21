import 'package:flutter/material.dart';

class CustomColorsExtension extends ThemeExtension<CustomColorsExtension> {
  final Color? primary;
  final Color? secondary;
  final Color? lightBackground;
  final Color? lightCardsBack;
  final Color? textPrimary;
  final Color? textSecondary;
  final Color? border;
  final Color? darkBackground;
  final Color? darkSurface;
  final Color? textPrimaryDark;
  final Color? textSecondaryDark;
  final Color? borderDark;
  final Color? background; // إضافة متغير جديد للخلفية
  CustomColorsExtension({
    this.primary,
    this.secondary,
    this.lightBackground,
    required this.lightCardsBack,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.darkBackground,
    required this.darkSurface,
    required this.textPrimaryDark,
    required this.textSecondaryDark,
    required this.borderDark,
    this.background, 
  });

  @override
  CustomColorsExtension copyWith({
    Color? primary,
    Color? secondary,
    Color? lightBackground,
    Color? lightCardsBack,
    Color? textPrimary,
    Color? textSecondary,
    Color? border,
    Color? darkBackground,
    Color? darkSurface,
    Color? textPrimaryDark,
    Color? textSecondaryDark,
    Color? borderDark,
    Color? background, // إضافة متغير جديد للخلفية
  }) {
    return CustomColorsExtension(
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      lightBackground: lightBackground ?? this.lightBackground,
      lightCardsBack: lightCardsBack ?? this.lightCardsBack,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      border: border ?? this.border,
      darkBackground: darkBackground ?? this.darkBackground,
      darkSurface: darkSurface ?? this.darkSurface,
      textPrimaryDark: textPrimaryDark ?? this.textPrimaryDark,
      textSecondaryDark: textSecondaryDark ?? this.textSecondaryDark,
      borderDark: borderDark ?? this.borderDark,
      background: background ?? this.background, 
    );
  }

  @override
  CustomColorsExtension lerp(
    ThemeExtension<CustomColorsExtension>? other,
    double t,
  ) {
    if (other is! CustomColorsExtension) return this;
    return CustomColorsExtension(
      primary: Color.lerp(primary, other.primary, t),
      secondary: Color.lerp(secondary, other.secondary, t),
      lightBackground: Color.lerp(lightBackground, other.lightBackground, t),
      lightCardsBack: Color.lerp(lightCardsBack, other.lightCardsBack, t),
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t),
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      border: Color.lerp(border, other.border, t)!,
      darkBackground: Color.lerp(darkBackground, other.darkBackground, t)!,
      darkSurface: Color.lerp(darkSurface, other.darkSurface, t)!,
      textPrimaryDark: Color.lerp(textPrimaryDark, other.textPrimaryDark, t)!,
      textSecondaryDark: Color.lerp(
        textSecondaryDark,
        other.textSecondaryDark,
        t,
      )!,
      borderDark: Color.lerp(borderDark, other.borderDark, t)!,
      background: Color.lerp(background, other.background, t),
    );
  }
}
