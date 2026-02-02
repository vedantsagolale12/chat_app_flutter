import 'dart:io';

import 'package:firebase_storage/firebase_storage.dart';

abstract class ChatStorageDatasource {
  Future<String> uploadChatImage(String chatId, String filePath);
}

class ChatStorageDatasourceImpl implements ChatStorageDatasource {
  final FirebaseStorage storage;

  ChatStorageDatasourceImpl(this.storage);

  @override
  Future<String> uploadChatImage(String chatId, String filePath) async {
    final ref = storage.ref(
      'chat_images/$chatId/${DateTime.now().millisecondsSinceEpoch}.jpg',
    );
    await ref.putFile(File(filePath));
    return await ref.getDownloadURL();
  }
}
