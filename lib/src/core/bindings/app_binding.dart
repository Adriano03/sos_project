import 'package:flutter_getit/flutter_getit.dart';
import 'package:dio/dio.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../../repositories/user/user_repository.dart';
import '../../repositories/user/user_repository_impl.dart';
import '../../services/auth_service.dart';
import '../interceptor/b4a_interceptor.dart';

class AppBinding extends ApplicationBindings {
  @override
  List<Bind<Object>> bindings() => [
        Bind.lazySingleton<Dio>((i) => Dio()..interceptors.add(B4aInterceptor())),
        Bind.lazySingleton<AudioPlayer>((i) => AudioPlayer()..setReleaseMode(ReleaseMode.loop)),
        Bind.lazySingleton<FlutterSecureStorage>((i) => const FlutterSecureStorage()),
        Bind.lazySingleton<UserRepository>((i) => UserRepositoryImpl(dio: i())),
        Bind.lazySingleton<AuthService>((i) => AuthService(storage: i(), repository: i())),
      ];
}
