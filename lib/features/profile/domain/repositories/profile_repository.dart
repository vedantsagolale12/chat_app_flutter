import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';

abstract class ProfileRepository {
  Future<UserProfileEntity> getProfile(String uid);
  Future<void> updateProfile(UserProfileEntity profile);
  Future<String> uploadProfileImage(String uid, String filePath);
}

