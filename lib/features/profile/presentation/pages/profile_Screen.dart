// profile_screen.dart
import 'package:firebase_services/core/di/injection.dart';
import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';
import 'package:firebase_services/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:firebase_services/features/profile/presentation/pages/profile_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  final String uid;
  const ProfileScreen({super.key, required this.uid});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final profileBloc = sl<ProfileBloc>();

  UserProfileEntity? _currentProfile;

  @override
  void initState() {
    super.initState();
    profileBloc.add(LoadProfile(widget.uid));
  }

  @override
  void dispose() {
    usernameController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void _updateControllers(UserProfileEntity profile) {
    usernameController.text = profile.username;
    bioController.text = profile.bio ?? '';
  }

  Future<void> _pickImage() async {
    if (_currentProfile == null) return;

    final picker = ImagePicker();
    final file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      profileBloc.add(UploadProfilePhoto(_currentProfile!.uid, file.path));
    }
  }

  void _saveProfile() {
    if (_currentProfile == null) return;

    final updated = UserProfileEntity(
      uid: _currentProfile!.uid,
      email: _currentProfile!.email,
      username: usernameController.text.trim(),
      bio: bioController.text.trim(),
      photoUrl: _currentProfile!.photoUrl,
    );

    profileBloc.add(UpdateProfile(updated));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: profileBloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('Profile',
        
        ),
         backgroundColor: const Color(0xFF020617),
         foregroundColor: Colors.white,
        ),
        body: BlocConsumer<ProfileBloc, ProfileState>(
          listener: (context, state) {
            if (state is ProfileFailure) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(state.message),
                  backgroundColor: Colors.red,
                ),
              );
            }

            if (state is ProfileLoaded) {
              _currentProfile = state.profile;
              _updateControllers(state.profile);
              if (state.profile.username == usernameController.text.trim() &&
                  state.profile.bio == bioController.text.trim()) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Profile updated successfully!'),
                    backgroundColor: Colors.green,
                    duration: Duration(seconds: 2),
                  ),
                );
              }
            }
          },
          builder: (context, state) {
            if (state is ProfileLoading || state is ProfileInitial) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state is ProfileLoaded) {
              return ProfileBody(
                profile: state.profile,
                onPickImage: _pickImage,
                onSaveProfile: _saveProfile,
                usernameController: usernameController,
                bioController: bioController,
              );
            }

            if (state is ProfileFailure) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 60,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      state.message,
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () => profileBloc.add(LoadProfile(widget.uid)),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}
