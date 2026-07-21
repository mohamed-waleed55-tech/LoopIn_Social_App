import '../../firebase_options_dev.dart';
import 'app_config.dart';
import 'main.dart';

void main() {
  final devConfig = AppConfig(
    appTitle: "LoopIn Dev",
    apiBaseUrl: "https://dev.api.loopin.com",
    environment: Environment.dev,
    firebaseOptions: DevFirebaseOptions.currentPlatform,
  );

  mainCommon(devConfig);
}
