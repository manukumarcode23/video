import 'package:flutter/material.dart';
import 'package:hlsflow/features/page/video_player_screen.dart';
import 'package:hlsflow/features/widget/video_card/video_player_option.dart';
import 'package:hlsflow/functions/control_functions.dart';
import 'package:hlsflow/theme/theme_font.dart';

class VideoPlayerListcard extends StatelessWidget {
  final Map<String, String> video;
  final VoidCallback? onDelete;
  final VoidCallback? onFavourite;
  final bool isFavourite;
  final bool isDownloaded;
  final VoidCallback? onDownload;
  final bool isSelection;
  final bool isSelectionMode;
  final VoidCallback? onLongPress;
  final VoidCallback? onTap;

  const VideoPlayerListcard({
    this.onDownload,
    super.key,
    required this.video,
    this.onDelete,
    this.onFavourite,
    this.isFavourite = false,
    this.isDownloaded = false,
    this.isSelection = false,
    this.isSelectionMode = false,
    this.onLongPress,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onLongPress: onLongPress,
      onTap: () {
        if (isSelectionMode) {
          onTap?.call();
        } else {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VideoPlayerScreen(video: video),
            ),
          );
        }
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 5),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16)),
        child: Row(
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: Image.asset(
                    video['thumbnail']!,
                    width: 130,
                    height: 85,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  bottom: 4,
                  right: 6,
                  child: Container(
                    height: 15,
                    width: 40,
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.5),
                    ),
                    child: Center(
                      child: ThemeFont.text(
                        video['duration']!,
                        style: ThemeFont.subtitle.copyWith(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ThemeFont.text(video['title']!, style: ThemeFont.title),
                  SizedBox(height: 8),
                  ThemeFont.text(
                    video['url']!,
                    style: ThemeFont.subtitle.copyWith(color: Colors.grey[500]),
                  ),
                  SizedBox(height: 4),
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 14,
                        color: Colors.grey[500],
                      ),
                      SizedBox(width: 4),
                      ThemeFont.text(
                        video['day']!,
                        style: ThemeFont.subtitle.copyWith(
                          color: Colors.grey[500],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            if (isSelectionMode)
              Padding(
                padding: const EdgeInsets.only(right: 12.0),
                child: Icon(
                  isSelection
                      ? Icons.check_circle
                      : Icons.radio_button_unchecked,
                  color: isSelection ? Colors.blue : Colors.grey[400],
                ),
              )
            else
              VideoPlayerOption(
                
                onCopyLink: ControlFunctions.onCopyLink(context, video),
                onShare: ControlFunctions.onShare(context, video),
                onDownload: onDownload,
                isDownloaded: isDownloaded,
                onDelete: onDelete,
                onFavourite: onFavourite,
                isFavourite: isFavourite,
                text: video['title']!,
              ),
          ],
        ),
      ),
    );
  }
}
