import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:loop_in/core/app_routing/Routes_names.dart';

class SignUpAppBar extends StatelessWidget implements PreferredSizeWidget {
  const SignUpAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: IconButton(
        onPressed: () {
          if (context.canPop()) {
            context.pop();
          } else {
            context.goNamed(RoutesNames.login);
          }
        },
        icon: Icon(
          Icons.arrow_back_ios_new_rounded,
          color: colors.onPrimary,
        ),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}