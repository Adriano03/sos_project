import 'package:firebase_core/firebase_core.dart';
import 'package:torch_controller/torch_controller.dart';

import '../firebase_options.dart';

class AppConfiguration {
  static Future<void> initialize() async {
    TorchController().initialize();
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  }
}
