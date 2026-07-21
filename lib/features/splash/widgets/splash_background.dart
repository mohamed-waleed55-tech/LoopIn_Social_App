import 'package:flutter/material.dart';
class SplashBackground extends StatelessWidget {
  final Widget child;
  final bool isDark;

  const SplashBackground({
    super.key,
    required this.child,
  required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration:  BoxDecoration(
        gradient: isDark ?
        LinearGradient(
          colors: [
            Color(0xff1A1A1A),
            Color(0xff2C2C2C),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ) : LinearGradient(
          colors: [
            Color(0xffF8FAFC),
            Color(0xffEAF3FF),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: child,
    );
  }
}