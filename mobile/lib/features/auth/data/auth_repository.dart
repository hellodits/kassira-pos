import 'package:dio/dio.dart';
import '../../../core/constants/api_constants.dart';
import '../domain/models/user_model.dart';

class AuthRepository {
  final Dio _dio;

  AuthRepository(this._dio);

  Future<UserModel> login(String email, String password) async {
    try {
      final response = await _dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.login}',
        data: {'email': email, 'password': password},
      );
      
      return UserModel.fromJson(response.data['data']);
    } catch (e) {
      throw Exception('Login failed: $e');
    }
  }

  Future<void> logout(String token) async {
    try {
      await _dio.post(
        '${ApiConstants.baseUrl}${ApiConstants.logout}',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
    } catch (e) {
      throw Exception('Logout failed: $e');
    }
  }

  Future<UserModel> getMe(String token) async {
    try {
      final response = await _dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.me}',
        options: Options(headers: {'Authorization': 'Bearer $token'}),
      );
      
      return UserModel.fromJson(response.data['data']);
    } catch (e) {
      throw Exception('Get user failed: $e');
    }
  }
}
