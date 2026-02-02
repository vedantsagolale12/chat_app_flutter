class UserEntity {
  final String uid;
  final String email;
  final String? username;

  UserEntity({
    required this.uid,
    required this.email,
    this.username,
  });
}

extension UserEntityMapper on UserEntity {
  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'email': email,
      'username': username,
    };
  }
}