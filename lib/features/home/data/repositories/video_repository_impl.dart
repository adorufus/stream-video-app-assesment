import 'package:video_streaming_app_assesment/features/home/data/datasources/video_remote_datasource.dart';
import 'package:video_streaming_app_assesment/features/home/domain/entities/video_response.dart';
import 'package:video_streaming_app_assesment/features/home/domain/repositories/video_repository.dart';

class VideoRepositoryImpl implements VideoRepository {
  final VideoRemoteDataSource dataSource;

  VideoRepositoryImpl(this.dataSource);

  @override
  Future<VideoResponse> getVideos({String? nextPageUrl}) {
    return dataSource.getVideos(nextPageUrl: nextPageUrl);
  }
}
