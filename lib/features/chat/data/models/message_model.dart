import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_services/core/utils/enums.dart';
import 'package:firebase_services/features/chat/domain/entity/message_entity.dart';
import 'package:json_annotation/json_annotation.dart';

@JsonSerializable()
class MessageModel extends MessageEntity {
  MessageModel({
    required super.id,
    required super.senderId,
    required super.receiverId,
    super.text,
    super.imageUrl,
    required super.type,
    required super.timestamp,
  });

  factory MessageModel.fromJson(Map<String, dynamic> json, String id) {
    return MessageModel(
      id: id,
      senderId: json['senderId'] as String,
      receiverId: json['receiverId'] as String,
      text: json['text'] as String?, 
      imageUrl: json['imageUrl'] as String?,
      type: json['type'] == 'image' ? MessageType.image : MessageType.text,
      timestamp: (json['timestamp'] as Timestamp).toDate(),
    );
  }

  Map<String, dynamic> toJson() => {
    'senderId': senderId,
    'receiverId': receiverId,
    'text': text,
    'imageUrl': imageUrl,
    'type': type.name,
    'timestamp': FieldValue.serverTimestamp(),
  };
}
