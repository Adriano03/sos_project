import 'package:bloc/bloc.dart';
import 'package:sos_project/src/services/auth/auth_service.dart';

import 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final AuthService service;

  SplashCubit({required this.service}) : super(SplashInitial());

  Future<void> login() async {
    if (await service.login()) {
      emit(SplashLoggedState());
    } else {
      emit(SplashErrorState(error: 'Erro ao realizar login'));
    }
  }
}
