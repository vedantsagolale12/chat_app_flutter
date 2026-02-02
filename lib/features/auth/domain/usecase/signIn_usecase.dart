import 'package:firebase_services/features/auth/domain/entities/user_entity.dart';
import 'package:firebase_services/features/auth/domain/repositories/auth_repository.dart';

class SignInUsecase {
  final AuthRepository repository;
  SignInUsecase(this.repository);
  Future<UserEntity> call(String email, String password) {
    return repository.signIn(email, password);
  }
}
