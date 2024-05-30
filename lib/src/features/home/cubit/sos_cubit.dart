import 'package:asyncstate/asyncstate.dart';
import 'package:bloc/bloc.dart';
import 'package:sos_project/src/repositories/location/location_repository.dart';
import 'package:sos_project/src/services/auth/auth_service.dart';
import 'package:sos_project/src/services/locator/locator_service.dart';

import 'sos_state.dart';

class SosCubit extends Cubit<SosState> {
  final LocationRepository _repository;
  final AuthService _authService;
  final LocatorService _locatorService;
  SosCubit({
    required LocationRepository repository,
    required AuthService authService,
    required LocatorService locatorService,
  })  : _repository = repository,
        _authService = authService,
        _locatorService = locatorService,
        super(SosInitial());

  Future<bool> activateSos() async {
    await _repository.distressOn(
      sessionToken: _authService.user!.sessionToken,
      latitude: _locatorService.position?.latitude ?? 0.0,
      longitude: _locatorService.position?.longitude ?? 0.0,
    ).asyncLoader();
    emit(DistressOnState());
    return true;
  }

  Future<void> deactiveSos() async {
    await _repository.distressOff(sessionToken: _authService.user!.sessionToken).asyncLoader();
    emit(DistressOffState());
  }
}
