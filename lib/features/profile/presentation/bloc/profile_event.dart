part of 'profile_bloc.dart';

abstract class ProfileEvent {}

class LoadProfile extends ProfileEvent {
  final String uid;
  LoadProfile(this.uid);
}

class UpdateProfile extends ProfileEvent {
  final UserProfileEntity profile;
  UpdateProfile(this.profile);
}

class UploadProfilePhoto extends ProfileEvent {
  final String uid;
  final String filePath;
  UploadProfilePhoto(this.uid, this.filePath);
}
