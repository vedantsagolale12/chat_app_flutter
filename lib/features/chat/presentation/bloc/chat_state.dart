part of 'chat_bloc.dart';

abstract class ChatState {}

class ChatInitial extends ChatState {}

class ChatLoading extends ChatState {}

class ChatLoaded extends ChatState {
  final List<MessageEntity> message;
  ChatLoaded(this.message);
}

class ChatFailure extends ChatState {
  final String message;
  ChatFailure(this.message);
}
