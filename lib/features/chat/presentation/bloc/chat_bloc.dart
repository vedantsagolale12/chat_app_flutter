import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:firebase_services/features/chat/domain/usecase/get_message_stream_usecase.dart';
import 'package:firebase_services/features/chat/domain/usecase/send_image_message_usecase.dart';
import 'package:firebase_services/features/chat/domain/usecase/send_message_usecase.dart';

part 'chat_event.dart';
part 'chat_state.dart';

class ChatBloc extends Bloc<ChatEvent, ChatState> {
  final GetMessageStreamUsecase getMessages;
  final SendMessageUsecase sendText;
  final SendImageUsecase sendImage;

  ChatBloc({
    required this.getMessages,
    required this.sendImage,
    required this.sendText,
  }) : super(ChatInitial()) {
    on<LoadMessage>(_onLoadMessages);
    on<SendTextMessage>(_onSendText);
    on<SendImageMessage>(_onSendImage);
  }

  Future<void> _onLoadMessages(
    LoadMessage event,
    Emitter<ChatState> emit,
  ) async {
    emit(ChatLoading());

    await emit.forEach<List<MessageEntity>>(
      getMessages(event.chatId),
      onData: (messages) {
        return ChatLoaded(messages);
      },
      onError: (_, __) {
        return ChatFailure('Failed to load messages');
      },
    );
  }

  Future<void> _onSendText(
    SendTextMessage event,
    Emitter<ChatState> emit,
  ) async {
    try {
      await sendText(event.chatId, event.message);
    } catch (_) {
      emit(ChatFailure('Failed to send message'));
    }
  }

  Future<void> _onSendImage(
    SendImageMessage event,
    Emitter<ChatState> emit,
  ) async {
    try {
      await sendImage(event.chatId, event.message);
    } catch (_) {
      emit(ChatFailure('Failed to send image'));
    }
  }
}
