import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:firebase_services/features/chat/domain/repositories/chat_repository.dart';

class SendMessageUsecase {
  final ChatRepository repository;

  SendMessageUsecase(this.repository);

  Future<void> call(String chatId, MessageEntity message) {
    return repository.sendMessage(chatId, message);
  }
}
