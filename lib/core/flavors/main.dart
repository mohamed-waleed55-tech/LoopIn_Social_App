import 'package:flutter/material.dart';

import 'app_config.dart';

void mainCommon(AppConfig config) {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(MyApp(config: config));
}

class MyApp extends StatelessWidget {
  final AppConfig config;
  const MyApp({super.key, required this.config});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: config.appTitle,
      home: Scaffold(
        body: Center(
          child: Text(
            'Welcome to ${config.appTitle}\nEnv: ${config.environment}',
          ),
        ),
      ),
    );
  }
}
