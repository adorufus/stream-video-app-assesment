import 'package:video_streaming_app_assesment/features/home/domain/entities/video_response.dart';
import 'package:video_streaming_app_assesment/features/home/domain/repositories/video_repository.dart';

class GetVideosUseCase {
  final VideoRepository repository;

  GetVideosUseCase(this.repository);

  Future<VideoResponse> call({String? nextPageUrl}) {
    return repository.getVideos(nextPageUrl: nextPageUrl);
  }
}
