// ignore: depend_on_referenced_packages
import 'package:meta/meta.dart';
import 'package:bloc/bloc.dart';
import 'package:sos_project/src/repositories/location/location_repository.dart';
import 'package:sos_project/src/services/auth/auth_service.dart';

import '../../../../data/models/user_model.dart';

part 'map_state.dart';

class MapCubit extends Cubit<MapState> {
  final LocationRepository _repository;
  final AuthService _authService;
  MapCubit({
    required LocationRepository repository,
    required AuthService authService,
  })  : _repository = repository,
        _authService = authService,
        super(MapInitial());

  Future<void> nearby({required enableLoading}) async {
    if (enableLoading) {
      emit(MapLoading());
    }
    final users = await _repository.nearby(sessionToken: _authService.user!.sessionToken);
    if (users != null) {
      if (users.isEmpty) {
        emit(MapEmpty());
      } else {
        emit(MapLoaded(users: users));
      }
    } else {
      emit(MapError());
    }
  }
}
