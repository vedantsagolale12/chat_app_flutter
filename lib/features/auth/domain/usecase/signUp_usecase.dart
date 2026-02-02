import 'package:firebase_services/features/auth/domain/entities/user_entity.dart';
import 'package:firebase_services/features/auth/domain/repositories/auth_repository.dart';

class SignUpUsecase {
  final AuthRepository repository;

  SignUpUsecase(this.repository);

  Future<UserEntity> call(String username, String email, String password) {
    return repository.signUp(username, email, password);
  }
}
