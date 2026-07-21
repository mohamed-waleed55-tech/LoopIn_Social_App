import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/app_validators/app_validators.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_bloc.dart';
import 'package:loop_in/features/auth/presentation/auth_bloc/auth_events.dart';
import 'package:loop_in/features/auth/presentation/widgets/custom_text_form_field.dart';
import 'package:loop_in/features/auth/presentation/widgets/sign_up_submit_button.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final TextEditingController _confirmPasswordController;

  @override
  void initState() {
    super.initState();
    _firstNameController = TextEditingController();
    _lastNameController = TextEditingController();
    _phoneController = TextEditingController();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onSignUpPressed() {
    if (_formKey.currentState?.validate() ?? false) {
      context.read<AuthBloc>().add(
            RegisterRequested(
              email: _emailController.text.trim(),
              password: _passwordController.text,
              displayName:
                  '${_firstNameController.text.trim()} ${_lastNameController.text.trim()}',
              photoURL: '',
              phoneNumber: _phoneController.text.trim(),
            ),
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomTextFormField(
            controller: _firstNameController,
            hint: 'First name',
            prefixIcon: Icons.person_outline,
            validator: AppValidators.firstName,
          ),
          SizedBox(height: 16.h),

          CustomTextFormField(
            controller: _lastNameController,
            hint: 'Last name',
            prefixIcon: Icons.person_outline,
            validator: AppValidators.lastName,
          ),
          SizedBox(height: 16.h),

          CustomTextFormField(
            controller: _phoneController,
            hint: 'Phone number',
            prefixIcon: Icons.phone_outlined,
            validator: AppValidators.phoneNumber,
          ),
          SizedBox(height: 16.h),

          CustomTextFormField(
            controller: _emailController,
            hint: 'Enter your email',
            prefixIcon: Icons.email_outlined,
            validator: AppValidators.email,
          ),
          SizedBox(height: 16.h),

          CustomTextFormField(
            controller: _passwordController,
            hint: 'Enter your password',
            obscureText: true,
            prefixIcon: Icons.lock_outline_rounded,
            validator: AppValidators.password,
          ),
          SizedBox(height: 16.h),

          CustomTextFormField(
            controller: _confirmPasswordController,
            hint: 'Confirm your password',
            obscureText: true,
            prefixIcon: Icons.lock_outline_rounded,
            validator: (value) => AppValidators.confirmPassword(
              value,
              _passwordController.text,
            ),
          ),
          SizedBox(height: 40.h),

          SignUpSubmitButton(onPressed: _onSignUpPressed),
        ],
      ),
    );
  }
}