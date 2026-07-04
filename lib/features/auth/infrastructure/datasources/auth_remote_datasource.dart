import 'package:dio/dio.dart';
import '../models/auth_response_model.dart';

class AuthRemoteDataSource {
  final Dio _dio = Dio(BaseOptions(
    baseUrl: 'http://10.0.2.2:8001/api',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
  ));

  Future<AuthResponseModel> login(String email, String password) async {
    final response = await _dio.post('/auth/login', data: {
      'email': email,
      'password': password,
    });
    return AuthResponseModel.fromJson(response.data);
  }

  Future<AuthResponseModel> register(String name, String email, String password) async {
    final response = await _dio.post('/auth/register', data: {
      'name': name,
      'email': email,
      'password': password,
    });
    return AuthResponseModel.fromJson(response.data);
  }
}