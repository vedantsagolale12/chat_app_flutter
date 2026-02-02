import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';

abstract class ChatRepository {
  Stream<List<MessageEntity>> getMessage(String chatId);
  Future<void> sendMessage(String chatId, MessageEntity message);
  Future<void> sendImageMessage(String chatId, MessageEntity message);
}
