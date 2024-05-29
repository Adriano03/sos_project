import 'package:dio/dio.dart';
import '../../data/models/user_model.dart';
import 'user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final Dio _dio;

  UserRepositoryImpl({required Dio dio}) : _dio = dio;

  @override
  Future<UserModel?> login() async {
    final response = await _dio.post('/login');

    if (response.statusCode == 200) {
      final userModel = UserModel.fromMap(response.data['result']['user']);
      return userModel;
    }
    return null;
  }

  @override
  Future<UserModel?> me({required String sessionToken}) async {
    final response = await _dio.post('/me', data: {'sessionToken': sessionToken});

    if (response.statusCode == 200) {
      if (response.data['result']['success'] ?? false) {
        final userModel = UserModel.fromMap(response.data['result']['user']);
        return userModel;
      }
    }
    return null;
  }

  @override
  Future<UserModel?> update({required UserModel user}) async {
    final response = await _dio.post('/update', data: user.toMap());

    if (response.statusCode == 200) {
      if (response.data['result']['success'] ?? false) {
        final userModel = UserModel.fromMap(response.data['result']['user']);
        return userModel;
      }
    }
    return null;
  }
}
