import 'package:firebase_services/core/di/injection.dart';
import 'package:firebase_services/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:firebase_services/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:firebase_services/features/auth/domain/repositories/auth_repository.dart';
import 'package:firebase_services/features/auth/domain/usecase/signIn_usecase.dart';
import 'package:firebase_services/features/auth/domain/usecase/signOut_usecase.dart';
import 'package:firebase_services/features/auth/domain/usecase/signUp_usecase.dart';
import 'package:firebase_services/features/auth/presentation/bloc/auth_bloc.dart';

Future<void> authModule() async {
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(sl(), sl()),
  );

  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  sl.registerLazySingleton(() => SignInUsecase(sl()));
  sl.registerLazySingleton(() => SignUpUsecase(sl()));
  sl.registerLazySingleton(() => SignOutUsecase(sl()));
  sl.registerFactory(
    () => AuthBloc(
      signInUsecase: sl(),
      signUpUsecase: sl(),
      signOutUsecase: sl(),
    ),
  );
}
