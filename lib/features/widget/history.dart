import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/video_card/video_player_listcard.dart';
import 'package:hlsflow/functions/control_functions.dart';
import 'package:hlsflow/preferences/video_data.dart';
import 'package:hlsflow/theme/theme_font.dart';

class History extends StatefulWidget {
  final bool isSelectionMode;
  final Set<int> selectedIndex;
  final Function(int) onItemTap;
  final Function(int) onItemLongPress;
  const History({
    super.key,
   required this.isSelectionMode,
   required this.selectedIndex,
   required this.onItemTap,
   required this.onItemLongPress,
  });

  @override
  State<History> createState() => _HistoryState();
}

class _HistoryState extends State<History> {
  @override
  Widget build(BuildContext context) {
    Theme.of(context);
    if (videos.isEmpty) {
      return Center(
        child: ThemeFont.text('No History yet', style: ThemeFont.labelText),
      );
    }
    return Expanded(
      child: ListView.separated(
        padding: const EdgeInsets.only(top: 16),
        itemCount: videos.length,
        itemBuilder: (context, index) {
          final video = videos[index];
        final isFavourite = favouriteVideos.contains(video);
        final isDownloaded = downloadedVideos.contains(video);
            
        return VideoPlayerListcard(
          onTap: () => widget.onItemTap(index),
          onLongPress: () => widget.onItemLongPress(index),
          isSelectionMode: widget.isSelectionMode,
          isSelection: widget.selectedIndex.contains(index),
          video: video,
          isFavourite: isFavourite,
          isDownloaded: isDownloaded,
            
          //delete function
          onDelete: ControlFunctions.onDelete(context, index, video, setState),
            
          //favourite function
          onFavourite: ControlFunctions.onFavourite(
            context,
            video,
            setState,
            isFavourite,
          ),
            
          //download function
          onDownload: ControlFunctions.onDownload(
            context,
            video,
            setState,
            isDownloaded,
          ),
        );
      },
            
      separatorBuilder: (context, index) {
        return const SizedBox(height: 16);
      },
            ),
    );
  }
}
