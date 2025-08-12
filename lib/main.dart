import 'package:flutter/material.dart';
import 'package:calmind/utils/theme/app_theme.dart';
import 'package:calmind/utils/theme/app_text_styles.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const CalmindApp());
}

class CalmindApp extends StatefulWidget {
  const CalmindApp({super.key});

  @override
  State<CalmindApp> createState() => _CalmindAppState();
}

class _CalmindAppState extends State<CalmindApp> {
  ThemeMode _themeMode = ThemeMode.system; // system / light / dark

  void _cycleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.system
          ? ThemeMode.light
          : _themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.system;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calmind',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _themeMode,
      home: HomePage(onToggleTheme: _cycleTheme, themeMode: _themeMode),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({super.key, required this.onToggleTheme, required this.themeMode});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final ts = context.textStyles; // ✅ tipografi kısayolu

    return Scaffold(
      appBar: AppBar(
        title: Text('Theme: ${themeMode.name}', style: ts.heading6Bold),
        actions: [
          IconButton(
            onPressed: onToggleTheme,
            icon: const Icon(Icons.brightness_6),
            tooltip: 'Temayı değiştir',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Heading 2 Bold', style: ts.heading2Bold),
          const SizedBox(height: 8),
          Text(
            'Body Regular – temaya göre otomatik renk',
            style: ts.bodyRegular, // color: onSurface
          ),
          const SizedBox(height: 8),
          Text(
            'Body2 Regular – ikincil metin',
            style: ts.body2Regular.copyWith(color: scheme.onSurfaceVariant),
          ),
          const SizedBox(height: 8),
          Text('Caption Regular', style: ts.captionRegular), // onSurfaceVariant default
          const SizedBox(height: 24),

          ElevatedButton(
            onPressed: onToggleTheme,
            child: Text('Temayı Değiştir', style: ts.bodyMedium.copyWith(color: scheme.onPrimary)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: onToggleTheme,
        child: const Icon(Icons.autorenew),
      ),
    );
  }
}
