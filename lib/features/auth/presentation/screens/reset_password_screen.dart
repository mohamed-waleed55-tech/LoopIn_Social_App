import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/app_validators/app_validators.dart';
import 'package:loop_in/core/error_handling/network_exceptions.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_bloc.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_events.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_states.dart';
import 'package:loop_in/features/auth/presentation/widgets/custom_text_form_field.dart';

class ResetPasswordScreen extends StatelessWidget {
  const ResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final formKey = GlobalKey<FormState>();
    final emailController = TextEditingController();

    void onResetPasswordPressed() {
      if (formKey.currentState?.validate() ?? false) {
        context.read<AuthBloc>().add(
              SendPasswordResetEmailRequested(
                email: emailController.text.trim(),
              ),
            );
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reset Password'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocConsumer<AuthBloc, AuthState>(
          listener: (context, state) {
            state.whenOrNull(
              passwordResetEmailSentSuccess: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Password reset link sent to your email!'),
                    backgroundColor: Colors.green,
                  ),
                );
                Navigator.of(context).pop();
              },
              passwordResetEmailFailure: (networkException) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                   content: Text(NetworkExceptions.getErrorMessage(networkException)),
                    backgroundColor: Colors.red,
                  ),
                );
              },
            );
          },
          builder: (context, state) {
            final isLoading = state.maybeWhen(
              passwordResetEmailLoading: () => true,
              orElse: () => false,
            );

            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 16.h),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Enter your email address to receive a password reset link.',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onSurfaceVariant,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 32.h),

                    // Custom Text Form Field
                    CustomTextFormField(
                      controller: emailController,
                      hint: 'Enter your email',
                      prefixIcon: Icons.email_outlined,
                      validator: AppValidators.email,
                    ),
                    SizedBox(height: 24.h),

                    // Submit Button
                    ElevatedButton(
                      onPressed: isLoading ? null : onResetPasswordPressed,
                      style: ElevatedButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: 14.h),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14.r),
                        ),
                      ),
                      child: isLoading
                          ? SizedBox(
                              height: 20.h,
                              width: 20.w,
                              child: const CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : Text(
                              'Send Reset Link',
                              style: TextStyle(fontSize: 16.sp),
                            ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}