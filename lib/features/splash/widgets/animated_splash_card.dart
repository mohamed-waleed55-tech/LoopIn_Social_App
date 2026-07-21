import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/Theming/app_colors/app_colors_theme_extension.dart';
import 'package:loop_in/features/splash/widgets/logo_widget.dart';
import 'package:loop_in/features/splash/widgets/app_name.dart';
class AnimatedSplashCard extends StatelessWidget {
  final Animation<double> fadeAnimation;
  final Animation<double> scaleAnimation;
  final Animation<double> rotationAnimation;
  final Animation<Offset> slideAnimation;

  const AnimatedSplashCard({
    super.key,
    required this.fadeAnimation,
    required this.scaleAnimation,
    required this.rotationAnimation,
    required this.slideAnimation,
  });
@override
Widget build(BuildContext context) {
  // شيلنا الـ isDark التشيك اليدوي
  final theme = Theme.of(context).extension<CustomColorsExtension>();

  return FadeTransition(
    opacity: fadeAnimation,
    child: SlideTransition(
      position: slideAnimation,
      child: ScaleTransition(
        scale: scaleAnimation,
        child: Container(
          width: 200.w,
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: theme?.background ?? (Theme.of(context).brightness == Brightness.dark ? Colors.grey[900] : Colors.white),
            borderRadius: BorderRadius.circular(30.r),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: .12),
                blurRadius: 40,
                offset: const Offset(0, 20),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LogoWidget(),
              SizedBox(height: 12.h),
              const AppName(),
            ],
          ),
        ),
      ),
    ),
  );
  }
}