import 'package:flutter/material.dart';
import 'package:flutter_wallpaper_plus/flutter_wallpaper_plus.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Video Wallpaper',
      theme: ThemeData.dark(useMaterial3: true),
      home: const WallpaperScreen(),
    );
  }
}

class WallpaperScreen extends StatefulWidget {
  const WallpaperScreen({super.key});

  @override
  State<WallpaperScreen> createState() => _WallpaperScreenState();
}

class _WallpaperScreenState extends State<WallpaperScreen> {
  String _status = 'Video select karke wallpaper set karo';

  Future<void> _setVideoWallpaper() async {
    setState(() {
      _status = 'System chooser khul raha hai...';
    });

    try {
      // NOTE: Apne video ka direct MP4 (H.264) link yahan daalo (max 100MB)
      const videoUrl =
          'https://commondatastorage.googleapis.com/gtv-videos-bucket/sample/ForBiggerBlazes.mp4';

      final result = await FlutterWallpaperPlus.setVideoWallpaper(
        source: WallpaperSource.url(videoUrl),
        target: WallpaperTarget.home,
        enableAudio: false,
        loop: true,
      );

      setState(() {
        _status = result.success
            ? '✅ Wallpaper set ho gaya!'
            : '❌ Error: ${result.message}';
      });
    } catch (e) {
      setState(() {
        _status = '❌ Error: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Video Wallpaper'),
        centerTitle: true,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.wallpaper, size: 80, color: Colors.blueAccent),
              const SizedBox(height: 24),
              Text(
                _status,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 32),
              ElevatedButton.icon(
                onPressed: _setVideoWallpaper,
                icon: const Icon(Icons.play_circle_fill),
                label: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                  child: Text(
                    'Set Video Wallpaper',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
