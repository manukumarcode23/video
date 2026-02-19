import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class FeedBack extends StatelessWidget {
  const FeedBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: ThemeFont.text('Feedback', style: ThemeFont.appBar),
      ),
      body: const Center(child: Text('Feedback')),
    );
  }
}
