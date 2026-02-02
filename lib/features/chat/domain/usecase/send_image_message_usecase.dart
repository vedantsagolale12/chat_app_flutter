import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:firebase_services/features/chat/domain/repositories/chat_repository.dart';

class SendImageUsecase {
  final ChatRepository repository;

  SendImageUsecase(this.repository);

  Future<void> call(String chatId, MessageEntity message) {
    return repository.sendImageMessage(chatId, message);
  }
}
