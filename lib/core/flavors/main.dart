import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:loop_in/core/flavors/loopIn_app.dart';

import '../app_routing/app_router.dart';
import 'app_config.dart';

void mainCommon(AppConfig config) async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: config.firebaseOptions);

  runApp(LoopInApp(config: config));
}


