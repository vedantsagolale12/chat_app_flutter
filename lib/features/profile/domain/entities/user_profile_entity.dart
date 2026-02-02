class UserProfileEntity {
  final String uid;
  final String username;
  final String email;
  final String? photoUrl;
  final String? bio;

  UserProfileEntity({
    required this.uid,
    required this.username,
    required this.email,
    this.photoUrl,
    this.bio,
  });
}
