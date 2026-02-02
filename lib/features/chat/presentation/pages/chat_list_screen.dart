import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class ChatsScreen extends StatelessWidget {
  const ChatsScreen({super.key});

  String _chatId(String a, String b) {
    return a.compareTo(b) < 0 ? '${a}_$b' : '${b}_$a';
  }

  @override
  Widget build(BuildContext context) {
    final currentUid = FirebaseAuth.instance.currentUser!.uid;

    return Scaffold(
      backgroundColor: const Color(0xFF020617),

      /// 🔝 AppBar
      appBar: AppBar(
        backgroundColor: const Color(0xFF020617),
        elevation: 0.5,
        title: const Text(
          'Chats',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person, color: Colors.white),
            onPressed: () {
              context.push(
                '/profile',
                extra: currentUid,
              );
            },
          ),
        ],
      ),

      /// 💬 Chats List
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF38BDF8),
              ),
            );
          }

          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return _EmptyChatsState();
          }

          final users = snapshot.data!.docs
              .where((doc) => doc.id != currentUid)
              .toList();

          if (users.isEmpty) {
            return _EmptyChatsState();
          }

          return ListView.separated(
            padding: const EdgeInsets.symmetric(
              vertical: 8,
            ),
            itemCount: users.length,
            separatorBuilder: (_, __) => const Divider(
              height: 1,
              color: Color(0xFF1E293B),
              indent: 72,
            ),
            itemBuilder: (context, index) {
              final user = users[index];
              final peerId = user.id;
              final peerName = user['username'];
              final email = user['email'];

              final chatId = _chatId(currentUid, peerId);

              return InkWell(
                onTap: () {
                  context.push(
                    '/chat',
                    extra: {
                      'chatId': chatId,
                      'currentUid': currentUid,
                      'peerId': peerId,
                      'peerName': peerName,
                    },
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      /// Avatar
                      CircleAvatar(
                        radius: 24,
                        backgroundColor:
                            const Color(0xFF38BDF8),
                        child: Text(
                          peerName[0].toUpperCase(),
                          style: const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      const SizedBox(width: 12),

                      /// Name + Email
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              peerName,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Color(0xFF94A3B8),
                              ),
                            ),
                          ],
                        ),
                      ),

                      /// Chevron
                      const Icon(
                        Icons.chevron_right,
                        color: Color(0xFF64748B),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

/// 🌑 Empty Chats UI
class _EmptyChatsState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: const [
          Icon(
            Icons.chat_outlined,
            size: 64,
            color: Color(0xFF475569),
          ),
          SizedBox(height: 16),
          Text(
            'No chats yet',
            style: TextStyle(
              fontSize: 16,
              color: Color(0xFFCBD5E1),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Start chatting with people',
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
