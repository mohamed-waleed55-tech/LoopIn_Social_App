import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/assets/images/images_manager.dart';

import 'auth_divider.dart';
import 'login_with_providers.dart';

class LoginSocialSection extends StatelessWidget {
  const LoginSocialSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const AuthDivider(),
        SizedBox(height: 30.h),
        
        LoginWithProviders(
          text: 'Sign in with Facebook',
          image: ImagesManager.facebookLogo,
          onTap: () {
            // Facebook Sign-In Logic
          },
        ),
        SizedBox(height: 16.h),

        LoginWithProviders(
          text: 'Sign in with Google',
          image: ImagesManager.googleLogo,
          onTap: () {
            // Google Sign-In Logic
          },
        ),
      ],
    );
  }
}