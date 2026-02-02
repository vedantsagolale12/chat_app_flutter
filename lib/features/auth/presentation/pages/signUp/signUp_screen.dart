import 'package:firebase_services/core/di/injection.dart';
import 'package:firebase_services/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_services/features/auth/presentation/pages/signUp/signUp_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final authBloc = sl<AuthBloc>();
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => authBloc,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthBloc, AuthState>(
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            return SignUpBody(
              usernameController: usernameController,
              emailController: emailController,
              passwordController: passwordController,
              onSignUp: () {
                debugPrint('EMAIL => "${emailController.text}"');
                debugPrint('PASSWORD => "${passwordController.text}"');
                debugPrint('USERNAME => "${usernameController.text}"');
                context.read<AuthBloc>().add(
                  SignUpRequested(
                    usernameController.text.trim(),
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  ),
                );
              },
              onSignIn: () {
                context.go('/');
              },
            );
          },
          listener: (context, state) {
            if (state is AuthSuccess) {
              context.go('/chats');
            }
            if (state is AuthFailure) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
        ),
      ),
    );
  }
}
