import 'package:firebase_services/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:firebase_services/features/chat/data/datasources/chat_storage_datasource.dart';
import 'package:firebase_services/features/chat/data/models/message_model.dart';
import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:firebase_services/features/chat/domain/repositories/chat_repository.dart';

class ChatRepositoryImpl extends ChatRepository {
  final ChatRemoteDatasource datasource;
  final ChatStorageDatasource storageDatasource;

  ChatRepositoryImpl(this.datasource, this.storageDatasource);

  @override
  Stream<List<MessageEntity>> getMessage(String chatId) {
    return datasource.getMessage(chatId);
  }

  @override
  Future<void> sendMessage(String chatId, MessageEntity message) {
    return datasource.sendMessage(
      chatId,
      MessageModel(
        id: '',
        senderId: message.senderId,
        receiverId: message.receiverId,
        type: message.type,
        timestamp: message.timestamp,
        text: message.text,
        imageUrl: message.imageUrl
      ),
    );
  }

  @override
  Future<void> sendImageMessage(String chatId, MessageEntity message) {
    return datasource.sendMessage(
      chatId,
      MessageModel(
        id: '',
        senderId: message.senderId,
        receiverId: message.receiverId,
        type: message.type,
        imageUrl: message.imageUrl,
        timestamp: message.timestamp,
        text: message.text
      ),
    );
  }
}
