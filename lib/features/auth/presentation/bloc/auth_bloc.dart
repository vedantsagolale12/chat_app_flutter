import 'package:equatable/equatable.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_services/core/utils/validations.dart';
import 'package:firebase_services/features/auth/domain/usecase/signOut_usecase.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_services/features/auth/domain/entities/user_entity.dart';
import 'package:firebase_services/features/auth/domain/usecase/signIn_usecase.dart';
import 'package:firebase_services/features/auth/domain/usecase/signUp_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignInUsecase signInUsecase;
  final SignUpUsecase signUpUsecase;
  final SignOutUsecase signOutUsecase;

  AuthBloc({
    required this.signInUsecase,
    required this.signUpUsecase,
    required this.signOutUsecase,
  }) : super(const AuthInitial()) {
    on<SignInRequested>(_onSignIn);
    on<SignUpRequested>(_onSignUp);
    on<SignOutRequested>(_onSignOut);
  }

  Future<void> _onSignIn(SignInRequested event, Emitter<AuthState> emit) async {
    emit(const AuthLoading());
    try {
      final UserEntity user = await signInUsecase(event.email, event.password);
      emit(AuthSuccess(user));
    } catch (e) {
      emit(const AuthFailure('Invalid email or password'));
    }
  }

  Future<void> _onSignUp(SignUpRequested event, Emitter<AuthState> emit) async {
    if (!isValidEmail(event.email)) {
      emit(const AuthFailure('Please enter a valid email address'));
      return;
    }

    if (event.password.length < 6) {
      emit(const AuthFailure('Password must be at least 6 characters'));
      return;
    }

    emit(const AuthLoading());

    try {
      final user = await signUpUsecase(
        event.username,
        event.email,
        event.password,
      );
      emit(AuthSuccess(user));
    } on FirebaseAuthException catch (e) {
      emit(AuthFailure(mapFirebaseError(e)));
    } catch (_) {
      emit(const AuthFailure('Unable to create account'));
    }
  }

  Future<void> _onSignOut(
    SignOutRequested event,
    Emitter<AuthState> emit,
  ) async {
    emit(const AuthLoading());
    await signOutUsecase();
    emit(const AuthInitial());
  }
}
