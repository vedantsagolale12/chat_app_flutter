import 'package:firebase_services/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_services/features/auth/domain/entities/user_entity.dart';
import 'package:firebase_services/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl extends AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<UserEntity> signIn(String email, String password) {
    return remoteDataSource.signIn(email, password);
  }

  @override
  Future<UserEntity> signUp(String username, String email, String password) {
    return remoteDataSource.signUp(username, email, password);
  }

  @override
  Future<void> signOut() {
    return remoteDataSource.signOut();
  }
}
