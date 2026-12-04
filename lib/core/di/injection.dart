import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:video_streaming_app_assesment/features/home/data/datasources/video_remote_datasource.dart';
import 'package:video_streaming_app_assesment/features/home/data/repositories/video_repository_impl.dart';
import 'package:video_streaming_app_assesment/features/home/domain/repositories/video_repository.dart';
import 'package:video_streaming_app_assesment/features/home/domain/usecases/get_video_usecase.dart';

final getIt = GetIt.instance;

void setupDependencies() {
  getIt.registerLazySingleton<Dio>(
    () => Dio(
      BaseOptions(
        baseUrl:
            'https://kreatif-berkah-abadi.github.io/mobile-tech-test-api/v1/',
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    ),
  );

  getIt.registerLazySingleton<VideoRemoteDataSource>(
    () => VideoRemoteDataSource(getIt()),
  );

  getIt.registerLazySingleton<VideoRepository>(
    () => VideoRepositoryImpl(getIt()),
  );

  getIt.registerLazySingleton<GetVideosUseCase>(
    () => GetVideosUseCase(getIt()),
  );
}
