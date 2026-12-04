import 'dart:async';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';
import 'package:video_streaming_app_assesment/features/home/domain/entities/video.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/widgets/video_player_controls.dart';

class VideoPlayerView extends StatefulWidget {
  final Video video;

  const VideoPlayerView({super.key, required this.video});

  @override
  State<VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<VideoPlayerView>
    with WidgetsBindingObserver {
  late VideoPlayerController _controller;

  bool _hasError = false;
  bool _showControls = true;

  Timer? _hideControlsTimer;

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

  Future<void> _initializePlayer() async {
    setState(() {
      _hasError = false;
    });

    try {
      await _controller.initialize();

      if (!mounted) return;

      _controller.addListener(_onPlayerValueChanged);

      setState(() {});
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _hasError = true;
      });
    }
  }

  Future<void> _retryPlayer() async {
    _hideControlsTimer?.cancel();

    _controller.removeListener(_onPlayerValueChanged);
    await _controller.dispose();

    if (!mounted) return;

    _controller = VideoPlayerController.networkUrl(
      Uri.parse(widget.video.streamUrl),
      videoPlayerOptions: VideoPlayerOptions(allowBackgroundPlayback: false),
    );

    await _initializePlayer();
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

    if (!_controller.value.isInitialized || !_controller.value.isPlaying) {
      return;
    }

    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (!mounted || !_controller.value.isPlaying) return;

      setState(() {
        _showControls = false;
      });
    });
  }

  void _togglePlayback() {
    if (!_controller.value.isInitialized) return;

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
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);

    switch (state) {
      case AppLifecycleState.inactive:
      case AppLifecycleState.paused:
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
        _pausePlayerOnFocusExit();
        break;

      case AppLifecycleState.resumed:
        break;
    }
  }

  void _onSeekStart() {
    _hideControlsTimer?.cancel();
  }

  void _onSeekEnd() {
    _startHideControlsTimer();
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

  Widget _buildBackButton() {
    return Positioned(
      top: 8,
      left: 8,
      child: _playerButton(
        size: 40,
        onPressed: () {
          Navigator.of(context).pop();
        },
        icon: const Icon(Icons.arrow_back, size: 22),
      ),
    );
  }

  Widget _buildPlayerSurface() {
    if (_hasError) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, color: Colors.white70, size: 40),
            const SizedBox(height: 12),
            const Text(
              'Unable to load video',
              style: TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _retryPlayer,
              icon: const Icon(Icons.refresh),
              label: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _toggleControls,
      child: ValueListenableBuilder<VideoPlayerValue>(
        valueListenable: _controller,
        builder: (context, value, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              VideoPlayer(_controller),

              if (value.isBuffering)
                const CircularProgressIndicator(color: Colors.white)
              else if (_showControls)
                _playerButton(
                  size: 64,
                  onPressed: _togglePlayback,
                  icon: Icon(
                    value.isPlaying ? Icons.pause : Icons.play_arrow,
                    size: 38,
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);

    _hideControlsTimer?.cancel();

    _controller.removeListener(_onPlayerValueChanged);
    _controller.dispose();

    super.dispose();
  }

  void _triggerTestError() {
    _hideControlsTimer?.cancel();

    setState(() {
      _hasError = true;
    });
  }

  void _onPlayerValueChanged() {
    if (!_controller.value.isInitialized) return;

    if (_controller.value.hasError && !_hasError) {
      _hideControlsTimer?.cancel();

      setState(() {
        _hasError = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isInitialized = _controller.value.isInitialized;

    return Column(
      children: [
        AspectRatio(
          aspectRatio: isInitialized ? _controller.value.aspectRatio : 16 / 9,
          child: Stack(
            children: [
              Positioned.fill(child: _buildPlayerSurface()),
              if (_showControls || _hasError || !isInitialized)
                _buildBackButton(),
            ],
          ),
        ),

        if (isInitialized && !_hasError) ...[
          VideoPlayerControls(
            controller: _controller,
            onSeekStart: _onSeekStart,
            onSeekEnd: _onSeekEnd,
          ),

          TextButton.icon(
            onPressed: _triggerTestError,
            icon: const Icon(Icons.bug_report),
            label: const Text('Trigger Test Error'),
          ),
        ],
      ],
    );
  }
}
