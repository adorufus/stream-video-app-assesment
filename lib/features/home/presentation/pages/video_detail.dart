import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:video_streaming_app_assesment/features/home/domain/entities/video.dart';

class VideoDetail extends StatefulWidget {
  final Video video;

  const VideoDetail({super.key, required this.video});

  @override
  State<VideoDetail> createState() => _VideoDetailState();
}

class _VideoDetailState extends State<VideoDetail> with WidgetsBindingObserver {
  late VideoPlayerController _controller;

  bool _hasError = false;
  Timer? _hideControlsTimer;
  bool _showControls = true;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.video.streamUrl),
      videoPlayerOptions: VideoPlayerOptions(allowBackgroundPlayback: false),
    );

    _initializePlayer();
  }

  void _toggleControls() {
    setState(() {
      _showControls = !_showControls;
    });

    if (_showControls) {
      _startHideControlsTimer();
    } else {
      _hideControlsTimer?.cancel();
    }
  }

  void _startHideControlsTimer() {
    _hideControlsTimer?.cancel();

    if (!_controller.value.isPlaying) return;

    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted || !_controller.value.isPlaying) return;

      setState(() {
        _showControls = false;
      });
    });
  }

  void _togglePlayback() {
    if (_controller.value.isPlaying) {
      _controller.pause();
      _hideControlsTimer?.cancel();

      setState(() {
        _showControls = true;
      });
    } else {
      _controller.play();

      setState(() {
        _showControls = true;
      });

      _startHideControlsTimer();
    }
  }

  Future<void> _initializePlayer() async {
    try {
      await _controller.initialize();

      if (!mounted) return;

      setState(() {});
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _hasError = true;
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
        _pausePlayerOnFocusExit();
        break;

      case AppLifecycleState.resumed:
        break;

      case AppLifecycleState.hidden:
        _pausePlayerOnFocusExit();
        break;
    }
  }

  void _pausePlayerOnFocusExit() {
    _hideControlsTimer?.cancel();

    if (!_controller.value.isInitialized) return;

    if (_controller.value.isPlaying) {
      _controller.pause();
    }

    if (mounted) {
      setState(() {
        _showControls = true;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    _hideControlsTimer?.cancel();

    _controller.dispose();

    super.dispose();
  }

  String _formatDuration(Duration duration) {
    final hours = duration.inHours;
    final minutes = duration.inMinutes.remainder(60);
    final seconds = duration.inSeconds.remainder(60);

    return [
      hours,
      minutes,
      seconds,
    ].map((value) => value.toString().padLeft(2, '0')).join(':');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildPlayer(),
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.video.title,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(widget.video.description),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _playerButton({
    required Widget icon,
    required VoidCallback onPressed,
    double size = 44,
  }) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.65),
        shape: BoxShape.circle,
      ),
      child: IconButton(
        onPressed: onPressed,
        icon: icon,
        color: Colors.white,
        padding: EdgeInsets.zero,
      ),
    );
  }

  Widget _buildPlayer() {
    if (_hasError) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: Text('Unable to load video')),
      );
    }

    if (!_controller.value.isInitialized) {
      return const AspectRatio(
        aspectRatio: 16 / 9,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    return Column(
      children: [
        AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: GestureDetector(
            onTap: _toggleControls,
            child: ValueListenableBuilder<VideoPlayerValue>(
              valueListenable: _controller,
              builder: (context, value, child) {
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    VideoPlayer(_controller),

                    if (_showControls)
                      Positioned(
                        top: 8,
                        left: 8,
                        child: SafeArea(
                          child: _playerButton(
                            size: 40,
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            icon: const Icon(Icons.arrow_back, size: 22),
                          ),
                        ),
                      ),

                    if (value.isBuffering)
                      const CircularProgressIndicator(color: Colors.white)
                    else if (_showControls)
                      Center(
                        child: _playerButton(
                          size: 64,
                          onPressed: _togglePlayback,
                          icon: Icon(
                            value.isPlaying ? Icons.pause : Icons.play_arrow,
                            size: 38,
                          ),
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
        _buildPlayerControls(),
      ],
    );
  }

  Widget _buildPlayerControls() {
    return ValueListenableBuilder<VideoPlayerValue>(
      valueListenable: _controller,
      builder: (context, value, child) {
        final position = value.position;
        final duration = value.duration;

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
              SliderTheme(
                data: SliderTheme.of(context).copyWith(
                  activeTrackColor: Colors.deepOrangeAccent,
                  inactiveTrackColor: Colors.white38,
                  thumbColor: Colors.deepOrangeAccent,
                  overlayColor: Colors.deepOrangeAccent.withValues(alpha: 0.2),
                  trackHeight: 3,
                  thumbShape: const RoundSliderThumbShape(
                    enabledThumbRadius: 6,
                  ),
                ),
                child: Slider(
                  value: currentPosition,
                  min: 0,
                  max: maxDuration,
                  onChangeStart: (_) {
                    _hideControlsTimer?.cancel();
                  },
                  onChangeEnd: (_) {
                    _startHideControlsTimer();
                  },
                  onChanged: (newPosition) {
                    _controller.seekTo(
                      Duration(milliseconds: newPosition.round()),
                    );
                  },
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(_formatDuration(position)),
                  Text(_formatDuration(duration)),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
