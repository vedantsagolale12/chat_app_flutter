import 'package:firebase_services/features/profile/domain/repositories/profile_repository.dart';

class UploadProfileImageUsecase {
  final ProfileRepository repository;
  
  UploadProfileImageUsecase(this.repository);
  
  Future<String> call(String uid, String filePath) {
    return repository.uploadProfileImage(uid, filePath);
  }}