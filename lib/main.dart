import 'package:flutter/material.dart';
import 'package:video_streaming_app_assesment/app/app.dart';
import 'package:video_streaming_app_assesment/app/provider_setup.dart';
import 'package:video_streaming_app_assesment/core/di/injection.dart';

void main() {
  setupDependencies();
  runApp(ProviderSetup(child: App()));
}
