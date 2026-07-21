import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:loop_in/core/app_routing/routes_names.dart';
import 'package:loop_in/core/error_handling/network_exceptions.dart';

import '../auth_bloc/auth_bloc.dart';
import '../auth_bloc/auth_states.dart';
import '../widgets/auth_header_background.dart';
import '../widgets/login_form.dart';
import '../widgets/login_social_section.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: BlocListener<AuthBloc, AuthState>(
        listener: (context, state) {
          if (state is LoginSuccess) {
            context.goNamed(RoutesNames.home);
          } else if (state is LoginFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  NetworkExceptions.getErrorMessage(state.networkException),
                ),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        },
        child: Stack(
          children: [
            const AuthHeaderBackground(),
            SafeArea(
              child: SingleChildScrollView(
                padding: REdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15.h),
                    const LoginForm(),
                    SizedBox(height: 30.h),
                    const LoginSocialSection(),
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