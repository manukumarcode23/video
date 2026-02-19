import 'package:flutter/material.dart';
import 'package:hlsflow/features/page/history_page.dart' show HistoryPage;
import 'package:hlsflow/features/page/menu_page/about.dart';
import 'package:hlsflow/features/page/menu_page/feedback.dart';
import 'package:hlsflow/features/page/menu_page/help_&support.dart';
import 'package:hlsflow/features/page/menu_page/reports.dart';
import 'package:hlsflow/features/page/setting_page.dart' show SettingsPage;
import 'package:hlsflow/features/page/video_player_screen.dart';
import 'package:hlsflow/features/widget/bottom_navigationbar.dart';
import 'package:hlsflow/preferences/video_data.dart';

import '../features/page/download_page.dart' show DownloadPage;

class AppRoutes {
  static const String home = '/home';
  static const String files = '/files';
  static const String settings = '/settings';
  static const String download = '/download';
  static const String videoPlayer = '/videoPlayer';
  static const String reports = '/reports';
  static const String about = '/about';
  static const String help = '/help & Support';
  static const String feedback = '/feedback';
 
  static Map<String, WidgetBuilder> getRoutes() {
    return {
      home: (context) => const BottomNavBar(),
      files: (context) => HistoryPage(),
      settings: (context) => const SettingsPage(),
      download: (context) => const DownloadPage(),
      videoPlayer: (context) => VideoPlayerScreen(video: videos[0]),
      reports: (context) => const Reports(),
      about: (context) => const About(),
      help: (context) => const HelpSupport(),
      feedback: (context) => const FeedBack(),
    };
  }
}
