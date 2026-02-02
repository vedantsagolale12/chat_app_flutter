// profile_body.dart
import 'package:firebase_services/features/auth/presentation/widgets/dark_input_field.dart';
import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';
import 'package:flutter/material.dart';

class ProfileBody extends StatelessWidget {
  final UserProfileEntity profile;
  final VoidCallback onPickImage;
  final VoidCallback onSaveProfile;
  final TextEditingController usernameController;
  final TextEditingController bioController;

  const ProfileBody({
    super.key,
    required this.profile,
    required this.onPickImage,
    required this.onSaveProfile,
    required this.usernameController,
    required this.bioController,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF020617),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 24,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              /// 👤 Profile Avatar
              Center(
                child: GestureDetector(
                  onTap: onPickImage,
                  child: Stack(
                    children: [
                      CircleAvatar(
                        radius: 60,
                        backgroundColor:
                            const Color(0xFF1E293B),
                        backgroundImage:
                            profile.photoUrl != null
                                ? NetworkImage(
                                    profile.photoUrl!,
                                  )
                                : null,
                        child: profile.photoUrl == null
                            ? const Icon(
                                Icons.person,
                                size: 60,
                                color: Color(0xFF94A3B8),
                              )
                            : null,
                      ),

                      /// Camera Icon
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor:
                              const Color(0xFF38BDF8),
                          child: const Icon(
                            Icons.camera_alt,
                            size: 18,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 32),

              /// Username
              DarkInputField(
                controller: usernameController,
                label: 'Username',
                icon: Icons.person_outline,
              ),

              const SizedBox(height: 16),

              /// Bio
              DarkInputField(
                controller: bioController,
                label: 'Bio',
                icon: Icons.info_outline,
               
              ),

              const SizedBox(height: 32),

              /// Save Button
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: onSaveProfile,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF38BDF8),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 🔒 Reusable Dark Input Field
