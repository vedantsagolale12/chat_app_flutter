import 'package:firebase_services/core/di/injection.dart';
import 'package:firebase_services/features/profile/data/datasources/profile_remote_datasource.dart';
import 'package:firebase_services/features/profile/data/datasources/storage_remote_datasource.dart';
import 'package:firebase_services/features/profile/data/repositories/profile_repository_impl.dart';
import 'package:firebase_services/features/profile/domain/repositories/profile_repository.dart';
import 'package:firebase_services/features/profile/domain/usecase/profile_image_usecase.dart';
import 'package:firebase_services/features/profile/domain/usecase/profile_usecase.dart';
import 'package:firebase_services/features/profile/presentation/bloc/profile_bloc.dart';

Future<void> profileModule() async {
  sl.registerLazySingleton<ProfileRemoteDatasource>(
    () => ProfileRemoteDatasourceImpl(sl()),
  );

  sl.registerLazySingleton<StorageRemoteDatasource>(
    () => StorageRemoteDatasourceImpl(sl()),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl(), sl()),
  );

  sl.registerLazySingleton(() => UploadProfileImageUsecase(sl()));
  sl.registerLazySingleton(() => GetProfileUsecase(sl()));
  sl.registerLazySingleton(() => UpdateProfileUsecase(sl()));

  sl.registerFactory(
    () => ProfileBloc(getProfile: sl(), updateProfile: sl(), uploadImage: sl()),
  );
}
