import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:video_streaming_app_assesment/core/di/injection.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/providers/video_provider.dart';

class ProviderSetup extends StatelessWidget {
  final Widget child;
  const ProviderSetup({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => VideoProvider(getVideosUsecase: getIt()),
        ),
      ],
      child: child,
    );
  }
}
