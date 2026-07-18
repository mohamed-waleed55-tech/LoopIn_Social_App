import 'app_config.dart';
import 'main.dart';

void main() {
  final prodConfig = AppConfig(
    appTitle: "LoopIn",
    apiBaseUrl: "https://api.loopin.com",
    environment: Environment.prod,
  );

  mainCommon(prodConfig);
}
