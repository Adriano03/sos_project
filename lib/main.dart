import 'package:asyncstate/asyncstate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:torch_controller/torch_controller.dart';
import 'src/core/bindings/app_binding.dart';
import 'src/features/home/home_module.dart';
import 'src/features/splash/splash_module.dart';

void main() {
  TorchController().initialize();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return FlutterGetIt(
      bindings: AppBinding(),
      modules: [
        SplashModule(),
        HomeModule(),
      ],
      builder: (context, routes, flutterGetItNavObserver) => AsyncStateBuilder(
        builder: (asyncNavigatorObserver) => MaterialApp(
          routes: routes,
          navigatorObservers: [flutterGetItNavObserver, asyncNavigatorObserver],
        ),
      ),
    );
  }
}
//! 3:27:44