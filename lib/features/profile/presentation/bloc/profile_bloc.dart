import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';
import 'package:firebase_services/features/profile/domain/usecase/profile_image_usecase.dart';
import 'package:firebase_services/features/profile/domain/usecase/profile_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'profile_event.dart';
part 'profile_state.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUsecase getProfile;
  final UpdateProfileUsecase updateProfile;
  final UploadProfileImageUsecase uploadImage;

  ProfileBloc({
    required this.getProfile,
    required this.updateProfile,
    required this.uploadImage,
  }) : super(ProfileInitial()) {
    on<LoadProfile>(_onLoad);
    on<UpdateProfile>(_onUpdate);
    on<UploadProfilePhoto>(_onUploadPhoto);
  }

  Future<void> _onLoad(LoadProfile event, Emitter<ProfileState> emit) async {
    emit(ProfileLoading());
    try {
      final profile = await getProfile(event.uid);
      emit(ProfileLoaded(profile));
    } catch (_) {
      emit(ProfileFailure("Unable to load profile"));
    }
  }

  Future<void> _onUpdate(
    UpdateProfile event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      await updateProfile(event.profile);
      emit(ProfileLoaded(event.profile));
    } catch (_) {
      emit(ProfileFailure("Unable to update profile"));
    }
  }

  Future<void> _onUploadPhoto(
    UploadProfilePhoto event,
    Emitter<ProfileState> emit,
  ) async {
    try {
      final url = await uploadImage(event.uid, event.filePath);

      if (state is ProfileLoaded) {
        final current = (state as ProfileLoaded).profile;

        final updated = UserProfileEntity(
          uid: current.uid,
          email: current.email,
          username: current.username,
          bio: current.bio,
          photoUrl: url,
        );

        await updateProfile(updated);
        emit(ProfileLoaded(updated));
      }
    } catch (_) {
      emit(ProfileFailure('Failed to upload image'));
    }
  }
}
