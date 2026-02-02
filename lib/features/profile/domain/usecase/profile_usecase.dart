import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';
import 'package:firebase_services/features/profile/domain/repositories/profile_repository.dart';

class GetProfileUsecase {
  final ProfileRepository repository;

  GetProfileUsecase(this.repository);

  Future<UserProfileEntity> call(String uid) {
    return repository.getProfile(uid);
  }
}

class UpdateProfileUsecase {
  final ProfileRepository repository;
  
  UpdateProfileUsecase(this.repository);
  
  Future<void> call(UserProfileEntity profile) {
    return repository.updateProfile(profile);
  }
}



