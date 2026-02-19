import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/video_card/video_player_listcard.dart';
import 'package:hlsflow/preferences/video_data.dart';
import 'package:hlsflow/theme/theme_font.dart';

class DownloadPage extends StatefulWidget {
  const DownloadPage({super.key});

  @override
  State<DownloadPage> createState() => _DownloadPageState();
}

class _DownloadPageState extends State<DownloadPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: ThemeFont.text(
            'Downloaded Videos',
            style: ThemeFont.appBar,
          ),
        ),
      ),
      body: downloadedVideos.isEmpty
          ? Center(
              child: ThemeFont.text(
                'No Downloaded Videos',
                style: ThemeFont.labelText,
              ),
            )
          : ListView.separated(
              padding: const EdgeInsets.only(top: 16),
              itemCount: downloadedVideos.length,
              itemBuilder: (context, index) {
                final downloadVideo = downloadedVideos[index];
                final isFavourite = favouriteVideos.contains(downloadVideo);
                final isDownloaded = downloadedVideos.contains(downloadVideo);
                return VideoPlayerListcard(
                  isFavourite: isFavourite,

                  //isFromDownlodPage
                  video: downloadVideo,

                  onDownload: () {
                    Navigator.pop(context);
                    setState(() {
                      downloadedVideos.removeAt(index);
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          isDownloaded
                              ? 'Removed from Downloaded'
                              : 'Added to Downloaded',
                        ),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  isDownloaded: isDownloaded,
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 16);
              },
            ),
    );
  }
}
