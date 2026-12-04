class Video {
  final String id;
  final String title;
  final String description;
  final String thumbnailUrl;
  final String streamUrl;
  final String format;
  final int durationSeconds;

  const Video({
    required this.id,
    required this.title,
    required this.description,
    required this.thumbnailUrl,
    required this.streamUrl,
    required this.format,
    required this.durationSeconds,
  });
}
