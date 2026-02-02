import 'package:firebase_services/features/auth/domain/entities/user_entity.dart';

abstract class AuthRepository {
  Future<UserEntity> signIn(String email, String password);
  Future<UserEntity> signUp(String username, String email, String password);
 Future<void> signOut();
}
