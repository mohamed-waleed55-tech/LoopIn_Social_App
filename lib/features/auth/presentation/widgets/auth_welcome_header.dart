import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loop_in/core/app_routing/Routes_names.dart';

class AuthWelcomeHeader extends StatelessWidget {
  const AuthWelcomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Welcome,',
              style: theme.textTheme.displayLarge?.copyWith(
                color: colors.onPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 28.sp,
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed:(){
                context.pushNamed(RoutesNames.register);
              },
              child: Text(
                'Sign Up',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
        Text(
          'Sign in to continue',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: colors.onPrimary.withAlpha(200),
          ),
        ),
      ],
    );
  }
}