import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/setting_layouts/appearance.dart';
import 'package:hlsflow/features/widget/setting_layouts/menu_items.dart';
import 'package:hlsflow/features/widget/setting_layouts/playback.dart';
import 'package:hlsflow/theme/theme_font.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String playbackQuality = 'High';
  bool autoPlay = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: ThemeFont.text('Settings', style: ThemeFont.appBar),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_chart_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Appearance Section
            ThemeFont.text(
              'Appearance',
              style: ThemeFont.menuText,
              color: Colors.blue,
            ),
            SizedBox(height: 16),
            //Appearance
            const Appearance(),

            const SizedBox(height: 32),

            // Playback Section
            ThemeFont.text(
              'Playback',
              style: ThemeFont.menuText,
              color: Colors.blue,
            ),
            const SizedBox(height: 16),
            Playback(),
            const SizedBox(height: 20),
            MenuItems(),

            const SizedBox(height: 16),

            // Other Section
          ],
        ),
      ),
    );
  }
}
