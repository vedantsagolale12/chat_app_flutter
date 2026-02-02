import 'package:firebase_services/core/di/injection.dart';
import 'package:firebase_services/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:firebase_services/features/chat/data/datasources/chat_storage_datasource.dart';
import 'package:firebase_services/features/chat/data/repositories/chat_repository_impl.dart';
import 'package:firebase_services/features/chat/domain/repositories/chat_repository.dart';
import 'package:firebase_services/features/chat/domain/usecase/get_message_stream_usecase.dart';
import 'package:firebase_services/features/chat/domain/usecase/send_image_message_usecase.dart';
import 'package:firebase_services/features/chat/domain/usecase/send_message_usecase.dart';
import 'package:firebase_services/features/chat/presentation/bloc/chat_bloc.dart';

Future<void> chatModule() async {
  sl.registerLazySingleton<ChatRemoteDatasource>(
    () => ChatRemoteDatasourceImpl(sl()),
  );

  sl.registerLazySingleton<ChatStorageDatasource>(
    () => ChatStorageDatasourceImpl(sl()),
  );

  sl.registerLazySingleton<ChatRepository>(
    () => ChatRepositoryImpl(sl(), sl()),
  );

  sl.registerLazySingleton(() => GetMessageStreamUsecase(sl()));
  sl.registerLazySingleton(() => SendImageUsecase(sl()));
  sl.registerLazySingleton(() => SendMessageUsecase(sl()));

  sl.registerFactory(
    () => ChatBloc(getMessages: sl(), sendImage: sl(), sendText: sl()),
  );
}
