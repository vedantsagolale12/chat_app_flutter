import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_services/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<UserModel> signIn(String email, String password);
  Future<UserModel> signUp(String username, String email, String password);
  Future<void> signOut();
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;
  AuthRemoteDataSourceImpl(this.firebaseAuth, this.firestore);

  @override
  Future<UserModel> signIn(String email, String password) async {
    final result = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    final user = result.user;
    if (user == null) {
      throw Exception("User Not Found");
    }
    final doc = await firestore.collection('users').doc(user.uid).get();

    if (!doc.exists) {
      throw Exception('User profile not found');
    }

    return UserModel.fromFirestore(doc.data()!, doc.id);
  }

  @override
  Future<UserModel> signUp(
    String username,
    String email,
    String password,
  ) async {
    final result = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = result.user;
    if (user == null) {
      throw Exception('User creation failed');
    }

    final userModel = UserModel(
      uid: user.uid,
      email: email,
      username: username,
    );

    await firestore.collection('users').doc(user.uid).set(userModel.toJson());

    return userModel;
  }

  @override
  Future<void> signOut() async {
    await firebaseAuth.signOut();
  }
}
