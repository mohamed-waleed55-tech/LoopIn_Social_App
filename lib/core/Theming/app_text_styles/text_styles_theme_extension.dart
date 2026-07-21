import 'package:flutter/material.dart';

class CustomTextStylesExtension
    extends ThemeExtension<CustomTextStylesExtension> {
  final TextStyle font32BlueBold;
  final TextStyle font14GrayRegular;

  CustomTextStylesExtension({
    required this.font32BlueBold,
    required this.font14GrayRegular,
  });

  @override
  CustomTextStylesExtension copyWith() => this;

  @override
  CustomTextStylesExtension lerp(
    ThemeExtension<CustomTextStylesExtension>? other,
    double t,
  ) => this;
}
