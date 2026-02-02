import 'package:firebase_services/features/profile/data/datasources/profile_remote_datasource.dart' show ProfileRemoteDatasource;
import 'package:firebase_services/features/profile/data/datasources/storage_remote_datasource.dart';
import 'package:firebase_services/features/profile/data/models/user_profile_model.dart';
import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';
import 'package:firebase_services/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl extends ProfileRepository {
  final ProfileRemoteDatasource profileRemote;
  final StorageRemoteDatasource storageRemote;

  ProfileRepositoryImpl(this.profileRemote, this.storageRemote);

  @override
  Future<UserProfileEntity> getProfile(String uid) {
    return profileRemote.getProfile(uid);
  }

  @override
  Future<void> updateProfile(UserProfileEntity profile) {
    return profileRemote.updateProfile(
      UserProfileModel(
        uid: profile.uid,
        username: profile.username,
        email: profile.email,
        photoUrl: profile.photoUrl,
        bio: profile.bio,
      ),
    );
  }

  @override
  Future<String> uploadProfileImage(String uid, String filePath) {
    return storageRemote.uploadProfileImage(uid, filePath);
  }
}
