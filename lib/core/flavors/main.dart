import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:loop_in/core/dependency_injection/injection.dart';
import 'package:loop_in/core/flavors/loopIn_app.dart';

import 'app_config.dart';

void mainCommon(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
   configureDependencies();
  await Firebase.initializeApp(options: config.firebaseOptions);

  runApp(LoopInApp(config: config));
}


