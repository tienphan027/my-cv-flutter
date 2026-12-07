import 'package:flutter/widgets.dart';

enum Lang { vi, en }

/// Một đoạn chữ có 2 phiên bản: tiếng Việt và tiếng Anh.
class Tr {
  final String vi;
  final String en;
  const Tr(this.vi, this.en);

  /// Dùng khi chữ giống nhau ở cả 2 ngôn ngữ (vd: tên công nghệ).
  const Tr.same(String text)
      : vi = text,
        en = text;

  String of(Lang lang) => lang == Lang.vi ? vi : en;
}

/// Giữ ngôn ngữ hiện tại cho cả cây widget. Đổi ngôn ngữ → mọi widget dùng context.t(...) tự vẽ lại.
class LangScope extends InheritedWidget {
  const LangScope({super.key, required this.lang, required this.onChanged, required super.child});
  final Lang lang;
  final ValueChanged<Lang> onChanged;

  static LangScope of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<LangScope>();
    assert(scope != null, 'LangScope not found');
    return scope!;
  }

  @override
  bool updateShouldNotify(LangScope oldWidget) => lang != oldWidget.lang;
}

extension LangContext on BuildContext {
  Lang get lang => LangScope.of(this).lang;
  String t(Tr text) => text.of(lang);
  void setLang(Lang lang) => getInheritedWidgetOfExactType<LangScope>()!.onChanged(lang);
}
