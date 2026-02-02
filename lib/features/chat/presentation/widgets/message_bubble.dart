import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:flutter/material.dart';
import 'package:firebase_services/core/utils/enums.dart';

class MessageBubble extends StatelessWidget {
  final MessageEntity message;
  final bool isMe;

  const MessageBubble({
    super.key,
    required this.message,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.all(6),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isMe ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(10),
        ),
        child: message.type == MessageType.text
            ? Text(
                message.text ?? '',
                style: TextStyle(
                  color: isMe ? Colors.white : Colors.black,
                ),
              )
            : Image.network(
                message.imageUrl!,
                width: 200,
              ),
      ),
    );
  }
}
