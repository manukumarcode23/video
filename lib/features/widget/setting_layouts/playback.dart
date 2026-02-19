import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class Playback extends StatefulWidget {
  const Playback({super.key});

  @override
  State<Playback> createState() => _PlaybackState();
}

class _PlaybackState extends State<Playback> {
  final qualities = ['Auto', 'Low', 'Medium', 'High'];
  String playbackQuality = 'Auto';
  bool autoPlay = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ThemeFont.text('Playback Quality', style: ThemeFont.title),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: qualities.map((quality) {
            final isSelected = playbackQuality == quality;
            return GestureDetector(
              onTap: () => setState(() => playbackQuality = quality),
              child: Row(
                children: [
                  Text(
                    quality,
                    style: TextStyle(
                      fontSize: 15,
                      color: isSelected ? Colors.blue : Colors.grey,
                      fontWeight: isSelected
                          ? FontWeight.w600
                          : FontWeight.normal,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.circle,
                    size: 12,
                    color: isSelected
                        ? Colors.blue
                        : Colors.grey.withValues(alpha: 0.3),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ThemeFont.text('Data Saver', style: ThemeFont.title),
            Switch(
              value: autoPlay,
              onChanged: (value) => setState(() => autoPlay = value),
              activeColor: Colors.blue,
            ),
          ],
        ),
      ],
    );
  }
}
