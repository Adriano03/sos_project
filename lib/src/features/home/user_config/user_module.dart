import 'package:flutter/material.dart';
import 'package:flutter_getit/flutter_getit.dart';
import 'package:sos_project/src/features/home/user_config/cubit/user_cubit.dart';
import 'package:sos_project/src/features/home/user_config/user_config.dart';
import 'package:sos_project/src/services/auth/auth_service.dart';

class UserModule extends FlutterGetItModulePageRouter {
  const UserModule({super.key});

  @override
  List<Bind<Object>> get bindings => [
        Bind.lazySingleton((i) => UserCubit(repository: i(), service: i())),
      ];

  @override
  WidgetBuilder get view => (_) => UserConfig(
        user: Injector.get<AuthService>().user!,
      );
}
