import "video.dart";

class VideoResponse {
  final int page;
  final int perPage;
  final int totalPages;
  final int totalItems;
  final String? nextPageUrl;
  final List<Video> data;

  const VideoResponse({
    required this.page,
    required this.perPage,
    required this.totalPages,
    required this.totalItems,
    required this.nextPageUrl,
    required this.data,
  });
}
