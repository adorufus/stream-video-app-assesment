import 'package:flutter/material.dart';
import 'package:video_streaming_app_assesment/features/home/domain/entities/video.dart';
import 'package:video_streaming_app_assesment/features/home/domain/usecases/get_video_usecase.dart';

class VideoProvider extends ChangeNotifier {
  final GetVideosUseCase getVideosUsecase;

  VideoProvider({required this.getVideosUsecase});

  final List<Video> _videos = [];

  List<Video> get videos => _videos;

  bool isLoading = false;
  bool isLoadingMore = false;
  String? nextPageUrl;
  String? errorMessage;

  bool get hasMore => nextPageUrl != null;

  Future<void> loadVideos() async {
    if (isLoading || _videos.isNotEmpty) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final result = await getVideosUsecase();

      _videos.addAll(result.data);
      nextPageUrl = result.nextPageUrl;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreVideos() async {
    if (isLoadingMore || isLoading || !hasMore) return;

    isLoadingMore = true;
    notifyListeners();

    try {
      final result = await getVideosUsecase(nextPageUrl: nextPageUrl);

      _videos.addAll(result.data);
      nextPageUrl = result.nextPageUrl;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoadingMore = false;
      notifyListeners();
    }
  }
}
