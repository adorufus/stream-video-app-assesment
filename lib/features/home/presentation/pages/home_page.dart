import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_streaming_app_assesment/core/constants/app_colors.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/providers/video_provider.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/widgets/video_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(_onScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VideoProvider>().loadVideos();
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients) return;

    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 300) {
      context.read<VideoProvider>().loadMoreVideos();
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text("Aplikasi Video Streaming"),
        automaticallyImplyLeading: false,
        elevation: 10,
      ),
      body: SafeArea(
        child: Consumer<VideoProvider>(
          builder: (context, provider, child) {
            if (provider.isLoading && provider.videos.isEmpty) {
              return const Center(child: CircularProgressIndicator());
            }

            if (provider.errorMessage != null && provider.videos.isEmpty) {
              return Center(child: Text(provider.errorMessage!));
            }

            if (provider.videos.isEmpty) {
              return const Center(child: Text('No videos available'));
            }
            return ListView.builder(
              controller: _scrollController,
              padding: EdgeInsets.all(25),
              itemCount:
                  provider.videos.length + (provider.isLoadingMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= provider.videos.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(child: CircularProgressIndicator()),
                  );
                }

                final video = provider.videos[index];

                return VideoCard(video: video);
              },
            );
          },
        ),
      ),
    );
  }
}
