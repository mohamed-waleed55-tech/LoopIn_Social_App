import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SignUpWelcomeHeader extends StatelessWidget {
  const SignUpWelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Sign Up',
          style: theme.textTheme.displayLarge?.copyWith(
            color: colors.onPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 28.sp,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          'Create a new account to start shopping',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onPrimary.withAlpha(200),
          ),
        ),
      ],
    );
  }
}