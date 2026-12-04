import 'package:flutter/material.dart';
import 'package:video_streaming_app_assesment/features/home/domain/entities/video.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/widgets/video_info.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/widgets/video_player_view.dart';

class VideoDetail extends StatelessWidget {
  final Video video;

  const VideoDetail({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              VideoPlayerView(video: video),
              VideoInfo(video: video),
            ],
          ),
        ),
      ),
    );
  }
}
