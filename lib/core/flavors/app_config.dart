import 'package:firebase_core/firebase_core.dart';

enum Environment { dev, prod }

class AppConfig {
  final String appTitle;
  final String apiBaseUrl;
  final Environment environment;
  final FirebaseOptions firebaseOptions;

  AppConfig({
    required this.appTitle,
    required this.apiBaseUrl,
    required this.environment,
    required this.firebaseOptions,
  });
}
