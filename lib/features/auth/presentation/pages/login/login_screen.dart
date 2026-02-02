import 'package:firebase_services/core/di/injection.dart';
import 'package:firebase_services/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:firebase_services/features/auth/presentation/pages/login/login_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final AuthBloc authBloc = sl<AuthBloc>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    authBloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => authBloc,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: BlocConsumer<AuthBloc, AuthState>(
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
          builder: (context, state) {
            if (state is AuthLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            return LoginBody(
              emailController: emailController,
              passwordController: passwordController,
              onSignIn: () {
                context.read<AuthBloc>().add(
                  SignInRequested(
                    emailController.text.trim(),
                    passwordController.text.trim(),
                  ),
                );
              },
              onSignUp: () {
                context.go('/signUp');
              },
            );
          },
        ),
      ),
    );
  }
}
