import 'package:firebase_services/features/profile/domain/entities/user_profile_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_profile_model.g.dart';

@JsonSerializable()
class UserProfileModel extends UserProfileEntity {
  UserProfileModel({
    required super.uid,
    required super.username,
    required super.email,
    super.photoUrl,
    super.bio,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json, String uid) =>
      _$UserProfileModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileModelToJson(this);
}
