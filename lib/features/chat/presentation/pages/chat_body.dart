// chat_body.dart
import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:flutter/material.dart';
import '../widgets/message_bubble.dart';

class ChatBody extends StatelessWidget {
  final List<MessageEntity> messages;
  final String currentUid;
  final bool isLoading;
  final TextEditingController messageController;
  final VoidCallback onSendText;
  final VoidCallback onSendImage;

  const ChatBody({
    super.key,
    required this.messages,
    required this.currentUid,
    required this.isLoading,
    required this.messageController,
    required this.onSendText,
    required this.onSendImage,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        /// 💬 Messages List
        Expanded(
          child: isLoading
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF38BDF8),
                  ),
                )
              : messages.isEmpty
                  ? _EmptyChatState()
                  : ListView.builder(
                      reverse: true,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 16,
                      ),
                      itemCount: messages.length,
                      itemBuilder: (context, index) {
                        final msg =
                            messages[messages.length - 1 - index];
                        final isMe = msg.senderId == currentUid;
                        return MessageBubble(
                          message: msg,
                          isMe: isMe,
                        );
                      },
                    ),
        ),

        /// ✍️ Message Input Bar
        _ChatInputBar(
          controller: messageController,
          onSendText: onSendText,
          onSendImage: onSendImage,
        ),
      ],
    );
  }
}

/// 🌑 Empty Chat UI
class _EmptyChatState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.chat_bubble_outline,
            size: 64,
            color: Color(0xFF475569),
          ),
          SizedBox(height: 16),
          Text(
            'No messages yet',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFFCBD5E1),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Start the conversation 👋',
            style: TextStyle(
              fontSize: 14,
              color: Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

/// 💬 Chat Input Bar (Floating Style)
class _ChatInputBar extends StatelessWidget {
  final TextEditingController controller;
  final VoidCallback onSendText;
  final VoidCallback onSendImage;

  const _ChatInputBar({
    required this.controller,
    required this.onSendText,
    required this.onSendImage,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 12),
        decoration: BoxDecoration(
          color: const Color(0xFF020617),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            /// Image Button
            IconButton(
              icon: const Icon(
                Icons.image_outlined,
                color: Color(0xFF38BDF8),
              ),
              onPressed: onSendImage,
            ),

            /// Message Field
            Expanded(
              child: TextField(
                controller: controller,
                style: const TextStyle(color: Colors.white),
                maxLines: null,
                textInputAction: TextInputAction.send,
                onSubmitted: (_) => onSendText(),
                decoration: InputDecoration(
                  hintText: 'Type a message...',
                  hintStyle:
                      const TextStyle(color: Color(0xFF64748B)),
                  filled: true,
                  fillColor: const Color(0xFF020617),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: const BorderSide(
                      color: Color(0xFF38BDF8),
                      width: 1.4,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(width: 8),

            /// Send Button
            Container(
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFF38BDF8),
              ),
              child: IconButton(
                icon: const Icon(Icons.send, color: Colors.black),
                onPressed: onSendText,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
