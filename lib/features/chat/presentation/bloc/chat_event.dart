part of 'chat_bloc.dart';

abstract class ChatEvent {}

class LoadMessage extends ChatEvent {
  final String chatId;
  LoadMessage(this.chatId);
}

class SendTextMessage extends ChatEvent {
  final String chatId;
  final MessageEntity message;
  SendTextMessage(this.chatId, this.message);
}

class SendImageMessage extends ChatEvent {
  final String chatId;
  final MessageEntity message;
  SendImageMessage(this.chatId, this.message);
}
