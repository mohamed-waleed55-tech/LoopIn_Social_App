import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/flavors/app_config.dart';

import '../Theming/app_theme/app_theme.dart';
import '../app_routing/app_router.dart';

class LoopInApp extends StatelessWidget {
  final AppConfig config;
  const LoopInApp({super.key,required this.config});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MaterialApp.router(
          routerConfig: AppRouter.router,
          title: 'LoopIn',
          theme: AppThemes.lightTheme,
          darkTheme: AppThemes.darkTheme,
          themeMode: ThemeMode.system,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
