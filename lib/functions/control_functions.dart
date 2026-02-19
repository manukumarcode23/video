import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hlsflow/preferences/video_data.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class ControlFunctions {
  //onCopyLink
  static VoidCallback onCopyLink(BuildContext context, Map video) {
    return () {
      Navigator.pop(context);
      if (video['url'] != null) {
        Clipboard.setData(ClipboardData(text: video['url']!));
      }
    };
  }

  //onShare
  static VoidCallback onShare(BuildContext context, Map video) {
    return () async {
      Navigator.pop(context);

      if (video['url'] != null && video['url']!.isNotEmpty) {
        // Load thumbnail from assets
        final byteData = await rootBundle.load(video['thumbnail']!);

        final tempDir = await getTemporaryDirectory();
        final file = await File('${tempDir.path}/thumbnail.png').writeAsBytes(
          byteData.buffer.asUint8List(
            byteData.offsetInBytes,
            byteData.lengthInBytes,
          ),
        );

        // Share text + image
        await SharePlus.instance.share(
          ShareParams(
            files: [XFile(file.path)],
            text: "${video['title']}\nWatch here: ${video['url']}",
          ),
        );
      }
    };
  }

  //onDelete
  static VoidCallback onDelete(
    BuildContext context,
    int index,
    Map<String, String> video,
    Function(VoidCallback) setState,
  ) {
    return () {
      Navigator.pop(context);
      setState(() {
        videos.removeAt(index);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Removed from History'),
          duration: Duration(seconds: 3),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () {
              // Restore the deleted video
              setState(() {
                videos.insert(index, video);
              });
            },
          ),
        ),
      );
    };
  }

  //onDownload
  static VoidCallback onDownload(
    BuildContext context,
    Map<String, String> video,
    Function(VoidCallback) setState,
    bool isDownloaded,
  ) {
    return () {
      Navigator.pop(context);
      setState(() {
        if (isDownloaded) {
          downloadedVideos.remove(video);
        } else {
          downloadedVideos.add(video);
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isDownloaded ? 'Removed from Downloaded' : 'Added to Downloaded',
          ),
          duration: Duration(seconds: 2),
        ),
      );
    };
  }

  //onFavourite
  static VoidCallback onFavourite(
    BuildContext context,
    Map<String, String> video,
    Function(VoidCallback) setState,
    bool isFavourite,
  ) {
    return () {
      Navigator.pop(context);
      setState(() {
        if (isFavourite) {
          favouriteVideos.remove(video);
        } else {
          favouriteVideos.add(video);
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            isFavourite ? 'Removed from Favourites' : 'Added to Favourites',
          ),
          duration: Duration(seconds: 2),
        ),
      );
    };
  }
}
