import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/assets/images/images_manager.dart';
class LogoWidget extends StatelessWidget {
  const LogoWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final logo = isDark
        ? ImagesManager.darkLogo
        : ImagesManager.lightLogo;

    return RotationTransition(
      turns: AlwaysStoppedAnimation(0),
      child: Image.asset(
        logo,
        width: 100.w,
        height: 100.w,
      ),
    );
  }
}