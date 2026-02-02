import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_services/features/profile/data/models/user_profile_model.dart';

abstract class ProfileRemoteDatasource {
  Future<UserProfileModel> getProfile(String uid);
  Future<void> updateProfile(UserProfileModel profile);
}

class ProfileRemoteDatasourceImpl extends ProfileRemoteDatasource {
  final FirebaseFirestore firestore;

  ProfileRemoteDatasourceImpl(this.firestore);

  @override
  Future<UserProfileModel> getProfile(String uid) async {
    final doc = await firestore.collection('users').doc(uid).get();
    if (!doc.exists) {
      throw Exception('Profile not found');
    }
    return UserProfileModel.fromJson(doc.data()!, doc.id);
  }

  @override
  Future<void> updateProfile(UserProfileModel profile) async {
    await firestore
        .collection('users')
        .doc(profile.uid)
        .update(profile.toJson());
  }
}
