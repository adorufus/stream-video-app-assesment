import 'package:dio/dio.dart';
import 'package:video_streaming_app_assesment/features/home/data/models/video_response_model.dart';

class VideoRemoteDataSource {
  final Dio dio;

  VideoRemoteDataSource(this.dio);

  Future<VideoResponseModel> getVideos({String? nextPageUrl}) async {
    final response = await dio.get(nextPageUrl ?? 'videos/page-1.json');

    return VideoResponseModel.fromJson(response.data);
  }
}
