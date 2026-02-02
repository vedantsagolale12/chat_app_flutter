import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_services/features/chat/data/models/message_model.dart';

abstract class ChatRemoteDatasource {
  Stream<List<MessageModel>> getMessage(String chatId);
  Future<void> sendMessage(String chatId, MessageModel message);
}

class ChatRemoteDatasourceImpl extends ChatRemoteDatasource {
  final FirebaseFirestore firestore;

  ChatRemoteDatasourceImpl(this.firestore);

  @override
  Stream<List<MessageModel>> getMessage(String chatId) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .orderBy('timestamp')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => MessageModel.fromJson(doc.data(), doc.id))
              .toList(),
        );
  }

  @override
  Future<void> sendMessage(String chatId, MessageModel message) {
    return firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add(message.toJson());
  }
}
