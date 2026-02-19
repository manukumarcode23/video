import 'package:flutter/material.dart';
import 'package:hlsflow/theme/theme_font.dart';

class UrlPaste extends StatelessWidget {
  const UrlPaste({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Container(
          height: 120,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            color: theme.cardColor,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 12, left: 15),
                child: Text('Enter video URL', style: ThemeFont.displayText),
              ),
              Spacer(),
              Divider(thickness: 2, indent: 15, endIndent: 15, height: 5),

              TextField(
                decoration: InputDecoration(
                  hintText: 'https://example.com/video.m3u8',
                  hintStyle: ThemeFont.displayText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
