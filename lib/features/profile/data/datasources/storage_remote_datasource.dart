import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

abstract class StorageRemoteDatasource {
  Future<String> uploadProfileImage(String uid, String filePath);
}

class StorageRemoteDatasourceImpl extends StorageRemoteDatasource {
  final FirebaseStorage storage;

  StorageRemoteDatasourceImpl(this.storage);

  @override
  Future<String> uploadProfileImage(String uid, String filePath) async {
    final ref = storage.ref('profile_images/$uid.jpg');
    await ref.putFile(File(filePath));
    return await ref.getDownloadURL();
  }
}
