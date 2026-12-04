import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:video_streaming_app_assesment/core/extensions/duration_extension.dart';

class VideoPlayerControls extends StatelessWidget {
  final VideoPlayerController controller;
  final VoidCallback onSeekStart;
  final VoidCallback onSeekEnd;

  const VideoPlayerControls({
    super.key,
    required this.controller,
    required this.onSeekStart,
    required this.onSeekEnd,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        final duration = value.duration;
        final position = value.position;

        final maxDuration = duration.inMilliseconds > 0
            ? duration.inMilliseconds.toDouble()
            : 1.0;

        final currentPosition = position.inMilliseconds
            .clamp(0, maxDuration.toInt())
            .toDouble();

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              Slider(
                value: currentPosition,
                min: 0,
                max: maxDuration,
                onChangeStart: (_) => onSeekStart(),
                onChangeEnd: (_) => onSeekEnd(),
                onChanged: (newPosition) {
                  controller.seekTo(
                    Duration(milliseconds: newPosition.round()),
                  );
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(position.inSeconds.toFormattedDuration()),
                  Text(duration.inSeconds.toFormattedDuration()),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
