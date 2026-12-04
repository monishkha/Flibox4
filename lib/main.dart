import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/home/presentation/flixbox_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FlixBoxApp());
}

class FlixBoxApp extends StatelessWidget {
  const FlixBoxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'FlixBox',
      theme: AppTheme.dark,
      home: const FlixBoxHome(),
    );
  }
}
