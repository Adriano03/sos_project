import 'package:asyncstate/asyncstate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/app_configuration.dart';
import 'src/core/bindings/app_binding.dart';
import 'src/features/home/home_module.dart';
import 'src/features/splash/splash_module.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppConfiguration.initialize();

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
          title: 'SOS',
          debugShowCheckedModeBanner: false,
          routes: routes,
          navigatorObservers: [flutterGetItNavObserver, asyncNavigatorObserver],
        ),
      ),
    );
  }
}
