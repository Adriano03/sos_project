import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/features/home/map/cubit/map_cubit.dart';
import 'package:sos_project/src/features/home/map/map_page.dart';

class MapModule extends FlutterGetItModulePageRouter {
  const MapModule({super.key});

  @override
  List<Bind<Object>> get bindings => [
        Bind.lazySingleton((i) => MapCubit(repository: i(), authService: i())),
      ];

  @override
  WidgetBuilder get view => (_) => MapPage(controller: Injector.get());
}
