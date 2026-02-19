import 'package:flutter/material.dart';
import 'package:hlsflow/features/widget/theme_controller.dart';
import 'package:hlsflow/preferences/shared_preferences.dart';
import 'package:hlsflow/routes/routes.dart';
import 'package:hlsflow/theme/app_theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await appPrefs.init();
  runApp(const HlsFlowX());
}

class HlsFlowX extends StatefulWidget {
  const HlsFlowX({super.key});

  @override
  State<HlsFlowX> createState() => _HlsFlowXState();
}

class _HlsFlowXState extends State<HlsFlowX> {
  @override
  void initState() {
    themeController.addListener(() => setState(() {}));

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: themeController,
      builder: (context, _) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          themeMode: themeController.mode,
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          initialRoute: AppRoutes.home,
          routes: AppRoutes.getRoutes(),
        );
      },
    );
  }
}
