import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_bloc.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_states.dart';

class SignUpSubmitButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SignUpSubmitButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          current.maybeWhen(registerLoading: () => true, orElse: () => true),
      builder: (context, state) {
        final isLoading = state.maybeWhen(
          registerLoading: () => true,
          orElse: () => false,
        );

        return SizedBox(
          width: double.infinity,
          height: 52.h,
          child: ElevatedButton(
            onPressed: isLoading ? null : onPressed,
            child: isLoading
                ? SizedBox(
                    height: 24.h,
                    width: 24.w,
                    child: CircularProgressIndicator(
                      color: colors.onPrimary,
                      strokeWidth: 2.5,
                    ),
                  )
                : Text(
                    'Sign Up',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.onPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
          ),
        );
      },
    );
  }
}