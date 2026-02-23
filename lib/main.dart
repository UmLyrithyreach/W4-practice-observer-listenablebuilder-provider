import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import '2_download_app/ui/providers/theme_color_provider.dart';
import '2_download_app/ui/screens/settings/settings_screen.dart';
import '2_download_app/ui/screens/downloads/downloads_screen.dart';
import '2_download_app/ui/theme/theme.dart';

void main() {
  runApp(DevicePreview(builder: (context) => MyApp(), enabled: !kReleaseMode));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _currentIndex = 1;

  final List<Widget> _pages = [DownloadsScreen(), SettingsScreen()];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        body: _pages[_currentIndex],
        bottomNavigationBar: ListenableBuilder(
          listenable: themeColorNotifier,
          builder: (context, child) {
            return BottomNavigationBar(
              currentIndex: _currentIndex,
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              selectedItemColor: themeColorNotifier.value.color,
              items: [
                BottomNavigationBarItem(
                  icon: Icon(Icons.home),
                  label: 'Downloads',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.search),
                  label: 'Settings',
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
