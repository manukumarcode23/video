import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class VideoPlayerScreen extends StatelessWidget {
  final Map<String, String> video;
  const VideoPlayerScreen({super.key, required this.video});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ThemeFont.text('Video Player', style: ThemeFont.appBar),
      ),
      body: Center(child: Text(video['title']!)),
    );
  }
}
