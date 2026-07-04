import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource _dataSource = AuthRemoteDataSource();

  @override
  Future<String> login(String email, String password) async {
    final response = await _dataSource.login(email, password);
    return response.token;
  }

  @override
  Future<String> register(String name, String email, String password) async {
    final response = await _dataSource.register(name, email, password);
    return response.token;
  }

  @override
  Future<UserEntity?> getCurrentUser(String token) async {
    return null;
  }
}