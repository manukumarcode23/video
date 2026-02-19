import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/video_card/video_player_listcard.dart';
import 'package:hlsflow/functions/control_functions.dart';
import 'package:hlsflow/preferences/video_data.dart';
import 'package:hlsflow/theme/theme_font.dart';

class Favourite extends StatefulWidget {
  const Favourite({super.key});

  @override
  State<Favourite> createState() => _FavouriteState();
}

class _FavouriteState extends State<Favourite> {
  @override
  Widget build(BuildContext context) {
    if (favouriteVideos.isEmpty) {
      return Center(
        child: Text('⭐ No favourites yet', style: ThemeFont.labelText),
      );
    }
    return ListView.separated(
      padding: const EdgeInsets.only(top: 16),
      itemCount: favouriteVideos.length,
      itemBuilder: (context, index) {
        final favVideo = favouriteVideos[index];
        final isDownloaded = downloadedVideos.contains(favVideo);
        final isFavourite = favouriteVideos.contains(favVideo);
        return VideoPlayerListcard(
          //onDelete
          onDelete: ControlFunctions.onDelete(
            context,
            index,
            favVideo,
            setState,
          ),

          //onDownload
          onDownload: ControlFunctions.onDownload(
            context,
            favVideo,
            setState,
            isDownloaded,
          ),
          //onFavourite
          onFavourite: ControlFunctions.onFavourite(
            context,
            favVideo,
            setState,
            isFavourite,
          ),

          //video
          video: favVideo,
          isFavourite: true,

          isDownloaded: isDownloaded,
        );
      },
      separatorBuilder: (context, index) {
        return const SizedBox(height: 16);
      },
    );
  }
}
