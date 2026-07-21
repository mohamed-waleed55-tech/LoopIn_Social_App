import '../../firebase_options_prod.dart';
import 'app_config.dart';
import 'main.dart';

void main() {
  final prodConfig = AppConfig(
    appTitle: "LoopIn",
    apiBaseUrl: "https://api.loopin.com",
    environment: Environment.prod,
    firebaseOptions: ProdFirebaseOptions.currentPlatform,
  );

  mainCommon(prodConfig);
}
