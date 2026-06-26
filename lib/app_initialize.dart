import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hive_ce_flutter/adapters.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/hive_registrar.g.dart';

class InitializeApp {
  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    await Hive.initFlutter();
    Hive.registerAdapters();

    setup();
    
  }
}
