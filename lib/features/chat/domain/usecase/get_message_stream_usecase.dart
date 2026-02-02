import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:firebase_services/features/chat/domain/repositories/chat_repository.dart';

class GetMessageStreamUsecase {
  final ChatRepository repository;

  GetMessageStreamUsecase(this.repository);

  Stream<List<MessageEntity>> call(String chatId) {
    return repository.getMessage(chatId);
  }
}
