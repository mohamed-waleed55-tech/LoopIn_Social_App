enum Environment { dev, prod }

class AppConfig {
  final String appTitle;
  final String apiBaseUrl;
  final Environment environment;

  AppConfig({
    required this.appTitle,
    required this.apiBaseUrl,
    required this.environment,
  });
}
