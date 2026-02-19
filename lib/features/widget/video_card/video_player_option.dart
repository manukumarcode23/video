import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class VideoPlayerOption extends StatelessWidget {
  final String text;
  final VoidCallback? onDelete;
  final VoidCallback? onDownload;
  final VoidCallback? onShare;
  final VoidCallback? onCopyLink;
  final VoidCallback? onFavourite;
  final bool isFavourite;
  final bool isDownloaded;
 
  const VideoPlayerOption({
    super.key,
    required this.text,
    this.onDelete,
    this.onDownload,
    this.onShare,
    this.onCopyLink,
    this.onFavourite,
    this.isFavourite = false,
    this.isDownloaded = false,
   
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(Icons.more_vert),
      onPressed: () {
        final theme = Theme.of(context);
        showModalBottomSheet(
          isScrollControlled: true,
          context: context,
          backgroundColor: theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          builder: (context) => Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                //video deatails
                ThemeFont.text(text, style: ThemeFont.labelText),
                SizedBox(height: 8),
                Divider(),
                SizedBox(height: 12),

                //Added to Favourite
                InkWell(
                  onTap: onFavourite,
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Icon(
                          isFavourite
                              ? Icons.favorite_outlined
                              : Icons.favorite_border_rounded,
                        ),
                        SizedBox(width: 12),
                        ThemeFont.text(
                          isFavourite
                              ? "Remove from Favourite"
                              : "Added to Favourite",
                          style: ThemeFont.title,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),

                //delete button
                if (!isDownloaded && onDelete != null) ...[
                  InkWell(
                    onTap: onDelete,
                    child: SizedBox(
                      height: 50,
                      child: Row(
                        children: [
                          const Icon(Icons.delete_outline),
                          const SizedBox(width: 12),
                          ThemeFont.text("Delete", style: ThemeFont.title),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                ],

                //share button
                InkWell(
                  onTap: onShare,
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Icon(Icons.share),
                        SizedBox(width: 12),
                        ThemeFont.text("Share", style: ThemeFont.title),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),

                //copy link button
                InkWell(
                  onTap: onCopyLink,
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Icon(Icons.copy),
                        SizedBox(width: 12),
                        ThemeFont.text("Copy Link", style: ThemeFont.title),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),

                //download button
                InkWell(
                  onTap: onDownload,
                  child: SizedBox(
                    height: 50,
                    child: Row(
                      children: [
                        Icon(
                          isDownloaded
                              ? Icons.check_circle_outline_outlined
                              : Icons.download,
                        ),
                        SizedBox(width: 12),
                        ThemeFont.text(
                          isDownloaded ? "Remove from Download" : "Download",
                          style: ThemeFont.title,
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(height: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
