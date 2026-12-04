import 'package:video_streaming_app_assesment/features/home/data/models/video_model.dart';
import 'package:video_streaming_app_assesment/features/home/domain/entities/video_response.dart';

class VideoResponseModel extends VideoResponse {
  const VideoResponseModel({
    required super.page,
    required super.perPage,
    required super.totalPages,
    required super.totalItems,
    required super.nextPageUrl,
    required super.data,
  });

  factory VideoResponseModel.fromJson(Map<String, dynamic> json) {
    return VideoResponseModel(
      page: json['page'],
      perPage: json['per_page'],
      totalPages: json['total_pages'],
      totalItems: json['total_items'],
      nextPageUrl: json['next_page_url'],
      data: (json['data'] as List)
          .map((item) => VideoModel.fromJson(item))
          .toList(),
    );
  }
}
