import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/repositories/location/location_repository.dart';

import '../../repositories/location/location_repository_impl.dart';
import 'cubit/sos_cubit.dart';
import 'home_page.dart';

class HomeModule extends FlutterGetItModule {
  @override
  List<Bind<Object>> get bindings => [
        Bind.lazySingleton<LocationRepository>((i) => LocationRepositoryImpl(dio: i())),
        Bind.lazySingleton(
          (i) => SosCubit(
            repository: i(),
            authService: i(),
            locatorService: i(),
          ),
        ),
      ];

  @override
  String get moduleRouteName => '/home';

  @override
  Map<String, WidgetBuilder> get pages => {
        '/': (context) => HomePage(controller: Injector.get()),
      };
}
