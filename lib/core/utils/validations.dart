import 'package:firebase_auth/firebase_auth.dart';

bool isValidEmail(String email) {
  return RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email);
}

String mapFirebaseError(FirebaseAuthException e) {
  switch (e.code) {
    case 'email-already-in-use':
      return 'This email is already registered';
    case 'invalid-email':
      return 'Invalid email address';
    case 'weak-password':
      return 'Password is too weak';
    default:
      return 'Authentication failed';
  }
}
