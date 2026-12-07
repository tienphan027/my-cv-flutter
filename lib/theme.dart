import 'package:flutter/material.dart';

/// Bảng màu của trang. Có 2 bộ: [dark] (nền tối) và [light] (nền sáng).
/// Dùng trong widget: `final pal = context.pal;` rồi `pal.accent`, `pal.muted`...
@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  const AppPalette({
    required this.bg,
    required this.bg2,
    required this.card,
    required this.border,
    required this.text,
    required this.muted,
    required this.accent,
    required this.accent2,
    required this.onAccent,
    required this.accentSoft,
    required this.accentLine,
    required this.accentGlow,
    required this.hoverBorder,
    required this.hoverBorder2,
    required this.tag2Bg,
    required this.tag2Line,
    required this.tag2Fg,
    required this.glow1,
    required this.glow2,
    required this.selectedCard,
    required this.chip,
  });

  final Color bg; // nền trang
  final Color bg2; // nền phụ (drawer, thẻ chọn ngôn ngữ)
  final Color card; // nền thẻ
  final Color border; // viền
  final Color text; // chữ chính
  final Color muted; // chữ phụ
  final Color accent; // màu nhấn chính (xanh ngọc)
  final Color accent2; // màu nhấn phụ (tím)
  final Color onAccent; // chữ nằm trên nền màu nhấn
  final Color accentSoft;
  final Color accentLine;
  final Color accentGlow;
  final Color hoverBorder;
  final Color hoverBorder2;
  final Color tag2Bg;
  final Color tag2Line;
  final Color tag2Fg;
  final Color glow1; // quầng sáng nền trang chọn ngôn ngữ
  final Color glow2;
  final Color selectedCard;
  final Color chip;

  static const dark = AppPalette(
    bg: Color(0xFF0B1020),
    bg2: Color(0xFF111831),
    card: Color(0x0AFFFFFF),
    border: Color(0x17FFFFFF),
    text: Color(0xFFE6E9F2),
    muted: Color(0xFF9AA3BD),
    accent: Color(0xFF4FD1C5),
    accent2: Color(0xFF7C83FF),
    onAccent: Color(0xFF0B1020),
    accentSoft: Color(0x1A4FD1C5),
    accentLine: Color(0x404FD1C5),
    accentGlow: Color(0x554FD1C5),
    hoverBorder: Color(0x664FD1C5),
    hoverBorder2: Color(0x667C83FF),
    tag2Bg: Color(0x1A7C83FF),
    tag2Line: Color(0x407C83FF),
    tag2Fg: Color(0xFFB3B7FF),
    glow1: Color(0x334FD1C5),
    glow2: Color(0x337C83FF),
    selectedCard: Color(0xFF141C38),
    chip: Color(0x14FFFFFF),
  );

  static const light = AppPalette(
    bg: Color(0xFFF6F7FB),
    bg2: Color(0xFFFFFFFF),
    card: Color(0xFFFFFFFF),
    border: Color(0x1F0B1020),
    text: Color(0xFF111827),
    muted: Color(0xFF586174),
    accent: Color(0xFF0D9488),
    accent2: Color(0xFF5B5FE0),
    onAccent: Color(0xFFFFFFFF),
    accentSoft: Color(0x140D9488),
    accentLine: Color(0x400D9488),
    accentGlow: Color(0x400D9488),
    hoverBorder: Color(0x800D9488),
    hoverBorder2: Color(0x805B5FE0),
    tag2Bg: Color(0x145B5FE0),
    tag2Line: Color(0x405B5FE0),
    tag2Fg: Color(0xFF4338CA),
    glow1: Color(0x2E2DD4BF),
    glow2: Color(0x2E818CF8),
    selectedCard: Color(0xFFF0FDFA),
    chip: Color(0x0F0B1020),
  );

  @override
  AppPalette copyWith() => this;

  @override
  AppPalette lerp(covariant AppPalette? other, double t) {
    if (other == null) return this;
    Color l(Color a, Color b) => Color.lerp(a, b, t)!;
    return AppPalette(
      bg: l(bg, other.bg),
      bg2: l(bg2, other.bg2),
      card: l(card, other.card),
      border: l(border, other.border),
      text: l(text, other.text),
      muted: l(muted, other.muted),
      accent: l(accent, other.accent),
      accent2: l(accent2, other.accent2),
      onAccent: l(onAccent, other.onAccent),
      accentSoft: l(accentSoft, other.accentSoft),
      accentLine: l(accentLine, other.accentLine),
      accentGlow: l(accentGlow, other.accentGlow),
      hoverBorder: l(hoverBorder, other.hoverBorder),
      hoverBorder2: l(hoverBorder2, other.hoverBorder2),
      tag2Bg: l(tag2Bg, other.tag2Bg),
      tag2Line: l(tag2Line, other.tag2Line),
      tag2Fg: l(tag2Fg, other.tag2Fg),
      glow1: l(glow1, other.glow1),
      glow2: l(glow2, other.glow2),
      selectedCard: l(selectedCard, other.selectedCard),
      chip: l(chip, other.chip),
    );
  }
}

extension PaletteContext on BuildContext {
  AppPalette get pal => Theme.of(this).extension<AppPalette>() ?? AppPalette.dark;
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
}

TextStyle monoOf(AppPalette pal) => TextStyle(fontFamily: 'monospace', color: pal.accent);

ThemeData buildTheme(Brightness brightness) {
  final pal = brightness == Brightness.dark ? AppPalette.dark : AppPalette.light;
  final base = brightness == Brightness.dark
      ? ThemeData.dark(useMaterial3: true)
      : ThemeData.light(useMaterial3: true);
  return base.copyWith(
    scaffoldBackgroundColor: pal.bg,
    colorScheme: brightness == Brightness.dark
        ? ColorScheme.dark(primary: pal.accent, secondary: pal.accent2, surface: pal.bg2)
        : ColorScheme.light(primary: pal.accent, secondary: pal.accent2, surface: pal.bg2),
    textTheme: base.textTheme.apply(bodyColor: pal.text, displayColor: pal.text),
    extensions: [pal],
  );
}

/// Cho phép widget bất kỳ gọi `context.toggleTheme()` để đổi sáng/tối.
class ThemeToggleScope extends InheritedWidget {
  const ThemeToggleScope({super.key, required this.onToggle, required super.child});
  final VoidCallback onToggle;

  @override
  bool updateShouldNotify(ThemeToggleScope oldWidget) => false;
}

extension ThemeToggleContext on BuildContext {
  void toggleTheme() => getInheritedWidgetOfExactType<ThemeToggleScope>()?.onToggle();
}

/// Nút ☀️/🌙 đổi giao diện sáng/tối, icon xoay khi đổi.
class ThemeToggleButton extends StatelessWidget {
  const ThemeToggleButton({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = context.isDark;
    final pal = context.pal;
    return Tooltip(
      message: dark ? 'Light mode' : 'Dark mode',
      child: InkWell(
        onTap: context.toggleTheme,
        customBorder: const CircleBorder(),
        child: Container(
          width: 38,
          height: 38,
          alignment: Alignment.center,
          decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: pal.border)),
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 400),
            transitionBuilder: (child, anim) => RotationTransition(
              turns: Tween<double>(begin: 0.5, end: 1).animate(anim),
              child: FadeTransition(opacity: anim, child: child),
            ),
            child: Icon(
              dark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
              key: ValueKey(dark),
              size: 20,
              color: pal.accent,
            ),
          ),
        ),
      ),
    );
  }
}
