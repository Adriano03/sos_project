import 'package:bloc/bloc.dart';
import 'package:sos_project/src/data/models/user_model.dart';
import 'package:sos_project/src/features/home/user_config/cubit/user_state.dart';
import 'package:sos_project/src/repositories/user/user_repository.dart';
import 'package:sos_project/src/services/auth/auth_service.dart';

class UserCubit extends Cubit<UserState> {
  final UserRepository _repository;
  final AuthService _service;

  UserCubit({
    required UserRepository repository,
    required AuthService service,
  })  : _repository = repository,
        _service = service,
        super(UserInitialState());

  Future<void> save(UserModel user) async {
    final userRepositoty = await _repository.update(user: user);
    if (userRepositoty != null) {
      _service.user = userRepositoty;
    }
  }
}
