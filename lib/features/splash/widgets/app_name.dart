import 'package:flutter/material.dart';
import 'package:loop_in/core/Theming/app_text_styles/text_styles_theme_extension.dart';

class AppName extends StatelessWidget {
  const AppName({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = Theme.of(context)
        .extension<CustomTextStylesExtension>();

    return Text(
      'LoopIn',
      style: textStyles?.font32BlueBold,
    );
  }
}