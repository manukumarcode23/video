import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class HelpSupport extends StatelessWidget {
  const HelpSupport({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: ThemeFont.text('Help & Support', style: ThemeFont.appBar)),
      body: const Center(child: Text('Help & Support')),
    );
  }
}