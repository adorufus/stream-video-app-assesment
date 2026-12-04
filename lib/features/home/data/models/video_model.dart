import 'package:video_streaming_app_assesment/features/home/domain/entities/video.dart';

class VideoModel extends Video {
  const VideoModel({
    required super.id,
    required super.title,
    required super.description,
    required super.thumbnailUrl,
    required super.streamUrl,
    required super.format,
    required super.durationSeconds,
  });

  factory VideoModel.fromJson(Map<String, dynamic> json) {
    return VideoModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      thumbnailUrl: json['thumbnail_url'],
      streamUrl: json['stream_url'],
      format: json['format'],
      durationSeconds: json['duration_seconds'],
    );
  }
}
