import 'package:video_streaming_app_assesment/features/home/domain/entities/video_response.dart';

abstract class VideoRepository {
  Future<VideoResponse> getVideos({String? nextPageUrl});
}
