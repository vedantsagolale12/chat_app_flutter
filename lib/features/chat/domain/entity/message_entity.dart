import 'package:firebase_services/core/utils/enums.dart';

class MessageEntity {
  final String id;
  final String senderId;
  final String receiverId;
  final String? text;
  final DateTime timestamp;
  final String? imageUrl;
  final MessageType type;

  MessageEntity({
    required this.id,
    required this.senderId,
    required this.receiverId,
    this.text,
    required this.timestamp,
    this.imageUrl,
    required this.type,
  });
}
