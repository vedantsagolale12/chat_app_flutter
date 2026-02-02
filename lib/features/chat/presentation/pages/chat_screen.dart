// chat_screen.dart
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_services/core/utils/enums.dart';
import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';

import '../bloc/chat_bloc.dart';
import 'chat_body.dart';

class ChatScreen extends StatefulWidget {
  final String chatId;
  final String currentUid;
  final String peerId;
  final String? peerName;

  const ChatScreen({
    super.key,
    required this.chatId,
    required this.currentUid,
    required this.peerId,
    this.peerName,
  });

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _messageController = TextEditingController();
  final ChatBloc _chatBloc = GetIt.instance<ChatBloc>();

  List<MessageEntity> _currentMessages = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _chatBloc.add(LoadMessage(widget.chatId));
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }

  void _sendText() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    final message = MessageEntity(
      id: '',
      senderId: widget.currentUid,
      receiverId: widget.peerId,
      text: text,
      type: MessageType.text,
      timestamp: DateTime.now(),
    );

    _chatBloc.add(SendTextMessage(widget.chatId, message));
    _messageController.clear();
    FocusScope.of(context).unfocus();
  }

  Future<void> _sendImage() async {
    final picker = ImagePicker();

    try {
      final file = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 70,
      );

      if (file == null) return;

      final message = MessageEntity(
        id: '',
        senderId: widget.currentUid,
        receiverId: widget.peerId,
        imageUrl: file.path,
        type: MessageType.image,
        timestamp: DateTime.now(),
      );

      _chatBloc.add(SendImageMessage(widget.chatId, message));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Failed to pick image: $e'),
        ),
      );
    }
  }

  void _handleChatState(BuildContext context, ChatState state) {
    if (state is ChatLoaded) {
      _currentMessages = state.message;
      _isLoading = false;
    } else if (state is ChatLoading) {
      _isLoading = true;
    } else if (state is ChatFailure) {
      _isLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text(state.message),
          action: SnackBarAction(
            label: 'Retry',
            textColor: Colors.white,
            onPressed: () =>
                _chatBloc.add(LoadMessage(widget.chatId)),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: _chatBloc,
      child: Scaffold(
        backgroundColor: const Color(0xFF020617),

        /// 🔝 Chat AppBar
        appBar: AppBar(
          backgroundColor: const Color(0xFF020617),
          elevation: 0.5,
          titleSpacing: 0,
          title: Row(
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: const Color(0xFF38BDF8),
                child: Text(
                  (widget.peerName ?? 'C')[0].toUpperCase(),
                  style: const TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text(
                widget.peerName ?? 'Chat',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.person_2, color: Colors.white),
              onPressed: () {
                context.push(
                  '/profile',
                  extra:
                      FirebaseAuth.instance.currentUser!.uid,
                );
              },
            ),
          ],
        ),

        /// 💬 Chat Body
        body: BlocConsumer<ChatBloc, ChatState>(
          listener: _handleChatState,
          builder: (context, state) {
            return ChatBody(
              messages: _currentMessages,
              currentUid: widget.currentUid,
              isLoading: _isLoading,
              messageController: _messageController,
              onSendText: _sendText,
              onSendImage: _sendImage,
            );
          },
        ),
      ),
    );
  }
}
