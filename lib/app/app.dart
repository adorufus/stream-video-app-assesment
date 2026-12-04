import 'package:flutter/material.dart';
import 'package:video_streaming_app_assesment/core/utils/theme.dart';
import 'package:video_streaming_app_assesment/features/home/presentation/pages/home_page.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: HomePage(),
    );
  }
}
