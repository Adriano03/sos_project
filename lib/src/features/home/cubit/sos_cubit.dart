import 'package:bloc/bloc.dart';
import 'package:sos_project/src/repositories/location/location_repository.dart';
import 'package:sos_project/src/services/auth_service.dart';

import 'sos_state.dart';

class SosCubit extends Cubit<SosState> {
  final LocationRepository _repository;
  final AuthService _authService;
  SosCubit({required LocationRepository repository, required AuthService authService})
      : _repository = repository,
        _authService = authService,
        super(SosInitial());

  Future<bool> activateSos() async {
    await _repository.distressOn(
      sessionToken: _authService.user!.sessionToken,
      latitude: 0,
      longitude: 0,
    );
    emit(DistressOnState());
    return true;
  }

  Future<void> deactiveSos() async {
    await _repository.distressOff(sessionToken: _authService.user!.sessionToken);
    emit(DistressOffState());
  }
}
