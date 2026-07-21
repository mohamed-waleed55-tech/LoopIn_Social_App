import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loop_in/core/app_routing/Routes_names.dart';
import 'package:loop_in/core/error_handling/network_exceptions.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_bloc.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_states.dart';
import 'package:loop_in/features/auth/presentation/widgets/auth_header_background.dart';
import 'package:loop_in/features/auth/presentation/widgets/sign_up_appbar.dart';

import '../widgets/sign_up_footer.dart';
import '../widgets/sign_up_form.dart';
import '../widgets/sign_up_welcome_header.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: const SignUpAppBar(),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          state.maybeWhen(
            registerSuccess: (user) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.check_circle_outline, color: Colors.white),
                      SizedBox(width: 8.w),
                      const Text('Account created successfully! Redirecting...'),
                    ],
                  ),
                  backgroundColor: Colors.green,
                  duration: const Duration(seconds: 2),
                ),
              );

              Future.delayed(const Duration(milliseconds: 1500), () {
                if (context.mounted) {
                  context.goNamed(RoutesNames.login);
                }
              });
            },
            registerFailure: (networkException) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Row(
                    children: [
                      const Icon(Icons.error_outline, color: Colors.white),
                      SizedBox(width: 8.w),
                      Expanded(
                        child: Text(
                          NetworkExceptions.getErrorMessage(networkException),
                        ),
                      ),
                    ],
                  ),
                  backgroundColor: colors.error,
                ),
              );
            },
            orElse: () {},
          );
        },
        child: Stack(
          children: [
            const AuthHeaderBackground(),
            SafeArea(
              child: SingleChildScrollView(
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                padding: REdgeInsets.fromLTRB(20, 8, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15.h),
                    const SignUpWelcomeHeader(),
                    SizedBox(height: 65.h),
                    const SignUpForm(),
                    SizedBox(height: 20.h),
                    const SignUpFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}