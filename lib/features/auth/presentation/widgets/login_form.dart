import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loop_in/core/app_routing/Routes_names.dart';
import 'package:loop_in/core/app_validators/app_validators.dart';

import '../auth_bloc/auth_bloc.dart';
import '../auth_bloc/auth_events.dart';
import '../auth_bloc/auth_states.dart';
import 'auth_welcome_header.dart';
import 'custom_text_form_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  
  String _email = '';
  String _password = '';

  void _submitForm() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState!.save();
      context.read<AuthBloc>().add(
            SignInRequested(
              email: _email,
              password: _password,
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const AuthWelcomeHeader(),
          SizedBox(height: 75.h),

          CustomTextFormField(
            hint: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            onSaved: (value) => _email = value!.trim(),
            validator: AppValidators.email,
          ),
          SizedBox(height: 16.h),

          CustomTextFormField(
            hint: 'Enter your password',
            obscureText: true,
            prefixIcon: Icons.lock_outline_rounded,
            onSaved: (value) => _password = value!,
            validator: AppValidators.loginPassword,
          ),

          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => context.pushNamed(RoutesNames.forgotPassword),
              child: Text(
                'Forgot Password?',
                style: theme.textTheme.titleSmall?.copyWith(
                  color: colors.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          SizedBox(height: 16.h),

          // 💡 إعادة بناء الزر فقط بناء على حالة الـ AuthState لرفع الأداء
          BlocBuilder<AuthBloc, AuthState>(
            buildWhen: (previous, current) =>
                current is LoginLoading ||
                previous is LoginLoading,
            builder: (context, state) {
              final isLoading = state is LoginLoading;

              return SizedBox(
                width: double.infinity,
                height: 52.h,
                child: ElevatedButton(
                  onPressed: isLoading ? null : _submitForm,
                  child: isLoading
                      ? SizedBox(
                          height: 24.h,
                          width: 24.w,
                          child: CircularProgressIndicator(
                            color: colors.primary,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Sign In',
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: colors.onPrimary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}