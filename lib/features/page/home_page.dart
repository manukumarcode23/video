import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/button.dart';
import 'package:hlsflow/features/widget/url_paste.dart';
import 'package:hlsflow/theme/theme_font.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Padding(
          padding: const EdgeInsets.only(top: 10, bottom: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Image.asset('assets/images/hlslogo.png', scale: 6),
              Text(
                'HLSFlowX',
                style: ThemeFont.appBarTitle.copyWith(letterSpacing: 1.5),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.file_download_outlined, size: 28),
                onPressed: () {
                  print('iconbutton pressed');
                },
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            UrlPaste(),
            PlayButton(),
            SizedBox(height: 33),
            // RecentHistory(),
            // SizedBox(height: 10),
            // Favourite(),
            // SizedBox(height: 33),
          ],
        ),
      ),
    );
  }
}