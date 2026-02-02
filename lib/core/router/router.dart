import 'package:firebase_services/features/auth/presentation/pages/login/login_screen.dart';
import 'package:firebase_services/features/auth/presentation/pages/signUp/signUp_screen.dart';
import 'package:firebase_services/features/chat/presentation/pages/chat_list_screen.dart';
import 'package:firebase_services/features/chat/presentation/pages/chat_screen.dart';
import 'package:firebase_services/features/profile/presentation/pages/profile_Screen.dart';
import 'package:go_router/go_router.dart';

final GoRouter router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const LoginScreen(),
      routes: [
        GoRoute(
          path: 'signUp',
          builder: (context, state) => const SignUpScreen(),
        ),

        // ✅ LANDING AFTER AUTH
        GoRoute(
          path: 'chats',
          builder: (context, state) => const ChatsScreen(),
        ),

        // ✅ SINGLE CHAT (REQUIRES EXTRA)
        GoRoute(
          path: 'chat',
          builder: (context, state) {
            final data = state.extra as Map<String, dynamic>;
            return ChatScreen(
              chatId: data['chatId'],
              currentUid: data['currentUid'],
              peerId: data['peerId'],
              peerName: data['peerName'],
            );
          },
        ),

        GoRoute(
          path: 'profile',
          builder: (context, state) {
            final uid = state.extra as String;
            return ProfileScreen(uid: uid);
          },
        ),
      ],
    ),
  ],
);
