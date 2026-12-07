import 'dart:ui' show PlatformDispatcher;

import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'home_page.dart';
import 'i18n.dart';
import 'language_page.dart';
import 'theme.dart';

const _prefKey = 'lang';
const _themeKey = 'theme';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences? prefs;
  try {
    prefs = await SharedPreferences.getInstance();
  } catch (_) {
    // Trình duyệt chặn lưu trữ → vẫn chạy bình thường, chỉ không nhớ lựa chọn.
  }
  runApp(CvApp(prefs: prefs, initialLang: _pickInitialLang(prefs)));
}

/// Thứ tự ưu tiên: ?lang=en|vi trên link → lựa chọn đã lưu → ngôn ngữ trình duyệt.
Lang _pickInitialLang(SharedPreferences? prefs) {
  Lang? parse(String? v) => v == 'en' ? Lang.en : (v == 'vi' ? Lang.vi : null);
  return parse(Uri.base.queryParameters['lang']) ??
      parse(prefs?.getString(_prefKey)) ??
      (PlatformDispatcher.instance.locale.languageCode == 'vi' ? Lang.vi : Lang.en);
}

class CvApp extends StatefulWidget {
  const CvApp({super.key, required this.prefs, required this.initialLang});
  final SharedPreferences? prefs;
  final Lang initialLang;

  @override
  State<CvApp> createState() => _CvAppState();
}

class _CvAppState extends State<CvApp> {
  late Lang _lang = widget.initialLang;

  /// Lựa chọn đã lưu → nếu chưa có thì theo cài đặt sáng/tối của máy.
  late ThemeMode _themeMode = switch (widget.prefs?.getString(_themeKey)) {
    'light' => ThemeMode.light,
    'dark' => ThemeMode.dark,
    _ => ThemeMode.system,
  };

  void _toggleTheme() {
    final systemDark = PlatformDispatcher.instance.platformBrightness == Brightness.dark;
    final isDark = _themeMode == ThemeMode.dark || (_themeMode == ThemeMode.system && systemDark);
    setState(() => _themeMode = isDark ? ThemeMode.light : ThemeMode.dark);
    widget.prefs?.setString(_themeKey, isDark ? 'light' : 'dark');
  }

  void _setLang(Lang lang) {
    if (lang == _lang) return;
    setState(() => _lang = lang);
    widget.prefs?.setString(_prefKey, lang.name);
  }

  // Link dạng .../#experience sẽ mở trang và cuộn tới mục "experience"
  static Route<void> _route(String? name) => MaterialPageRoute(
        builder: (_) => HomePage(initialSection: (name ?? '').replaceAll('/', '')),
      );

  /// Mặc định mở trang chọn ngôn ngữ trước.
  /// Bỏ qua trang này nếu link đã ghi sẵn ngôn ngữ (?lang=en) hoặc trỏ thẳng tới 1 mục (#experience).
  static List<Route<dynamic>> _initialRoutes(String name) {
    final section = name.replaceAll('/', '');
    final langInUrl = Uri.base.queryParameters.containsKey('lang');
    if (section.isNotEmpty || langInUrl) return [_route(name)];
    return [MaterialPageRoute<void>(builder: (_) => const LanguagePage())];
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: _lang == Lang.vi ? 'Phan Tiến — Mobile Developer' : 'Phan Tien — Mobile Developer',
      debugShowCheckedModeBanner: false,
      theme: buildTheme(Brightness.light),
      darkTheme: buildTheme(Brightness.dark),
      themeMode: _themeMode,
      themeAnimationDuration: const Duration(milliseconds: 450),
      builder: (context, child) => ThemeToggleScope(
        onToggle: _toggleTheme,
        child: LangScope(lang: _lang, onChanged: _setLang, child: child ?? const SizedBox()),
      ),
      onGenerateInitialRoutes: _initialRoutes,
      onGenerateRoute: (settings) => _route(settings.name),
    );
  }
}
