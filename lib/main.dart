import 'package:flutter/material.dart';

import 'home_page.dart';
import 'theme.dart';

void main() => runApp(const CvApp());

class CvApp extends StatelessWidget {
  const CvApp({super.key});

  // Link dạng .../my-cv/#experience sẽ mở trang và cuộn tới mục "experience"
  static Route<void> _route(String? name) => MaterialPageRoute(
        builder: (_) => HomePage(initialSection: (name ?? '').replaceAll('/', '')),
      );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Phan Tiến — Mobile Developer',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(),
      onGenerateInitialRoutes: (name) => [_route(name)],
      onGenerateRoute: (settings) => _route(settings.name),
    );
  }
}
