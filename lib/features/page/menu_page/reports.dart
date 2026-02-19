import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class Reports extends StatelessWidget {
  const Reports({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: ThemeFont.text('Reports', style: ThemeFont.appBar)),
      body: const Center(child: Text('Reports')),
    );
  }
}
