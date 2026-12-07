import 'dart:math' as math;

import 'package:flutter/material.dart';

import 'data/cv_data.dart';
import 'home_page.dart';
import 'i18n.dart';
import 'theme.dart';
import 'widgets/reveal.dart';

/// Trang mở đầu: chọn ngôn ngữ → hiệu ứng chọn → bấm xác nhận để mở CV.
class LanguagePage extends StatefulWidget {
  const LanguagePage({super.key});

  @override
  State<LanguagePage> createState() => _LanguagePageState();
}

class _LanguagePageState extends State<LanguagePage> with SingleTickerProviderStateMixin {
  // Nền chuyển động chậm (2 quầng sáng trôi nhẹ)
  late final AnimationController _bg =
      AnimationController(vsync: this, duration: const Duration(seconds: 12))..repeat();
  Lang? _selected;
  bool _leaving = false;

  @override
  void dispose() {
    _bg.dispose();
    super.dispose();
  }

  void _confirm() {
    final lang = _selected;
    if (lang == null || _leaving) return;
    setState(() => _leaving = true);
    context.setLang(lang);
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 800),
        pageBuilder: (_, __, ___) => const HomePage(),
        transitionsBuilder: (_, animation, __, child) {
          final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutCubic);
          return FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 1.06, end: 1).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final narrow = size.width < 640;

    final options = [
      _LangOption(
        code: 'VI',
        title: 'Tiếng Việt',
        subtitle: 'Xem CV bằng tiếng Việt',
        selected: _selected == Lang.vi,
        dimmed: _selected != null && _selected != Lang.vi,
        onTap: () => setState(() => _selected = Lang.vi),
      ),
      _LangOption(
        code: 'EN',
        title: 'English',
        subtitle: 'View CV in English',
        selected: _selected == Lang.en,
        dimmed: _selected != null && _selected != Lang.en,
        onTap: () => setState(() => _selected = Lang.en),
      ),
    ];

    return Scaffold(
      body: Stack(
        children: [
          // Nền
          Positioned.fill(
            child: AnimatedBuilder(
              animation: _bg,
              builder: (context, _) {
                final t = _bg.value * 2 * math.pi;
                return Stack(
                  children: [
                    _Glow(
                      color: const Color(0x334FD1C5),
                      size: 520,
                      left: size.width * 0.15 + math.cos(t) * 60,
                      top: size.height * 0.2 + math.sin(t) * 40,
                    ),
                    _Glow(
                      color: const Color(0x337C83FF),
                      size: 600,
                      left: size.width * 0.6 + math.sin(t) * 70,
                      top: size.height * 0.45 + math.cos(t) * 50,
                    ),
                  ],
                );
              },
            ),
          ),
          // Nội dung
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 40),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 720),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Reveal(
                      child: Container(
                        width: 84,
                        height: 84,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: [AppColors.accent, AppColors.accent2],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          boxShadow: [BoxShadow(color: Color(0x554FD1C5), blurRadius: 40)],
                        ),
                        child: const Text('PT',
                            style: TextStyle(
                                fontSize: 30, fontWeight: FontWeight.w800, color: AppColors.bg)),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Reveal(
                      delay: 120,
                      child: Text(
                        Profile.name,
                        style: TextStyle(fontSize: narrow ? 38 : 52, fontWeight: FontWeight.w800),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Reveal(
                      delay: 220,
                      child: ShaderMask(
                        blendMode: BlendMode.srcIn,
                        shaderCallback: (rect) =>
                            const LinearGradient(colors: [AppColors.accent, AppColors.accent2])
                                .createShader(rect),
                        child: Text(Profile.role,
                            style: TextStyle(fontSize: narrow ? 22 : 28, fontWeight: FontWeight.w700)),
                      ),
                    ),
                    const SizedBox(height: 40),
                    const Reveal(
                      delay: 320,
                      child: Text(
                        'Chọn ngôn ngữ  ·  Choose your language',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16, color: AppColors.muted, letterSpacing: 0.3),
                      ),
                    ),
                    const SizedBox(height: 24),
                    if (narrow)
                      Column(
                        children: [
                          Reveal(delay: 420, child: options[0]),
                          const SizedBox(height: 16),
                          Reveal(delay: 520, child: options[1]),
                        ],
                      )
                    else
                      Row(
                        children: [
                          Expanded(child: Reveal(delay: 420, child: options[0])),
                          const SizedBox(width: 20),
                          Expanded(child: Reveal(delay: 520, child: options[1])),
                        ],
                      ),
                    const SizedBox(height: 32),
                    _ConfirmButton(lang: _selected, loading: _leaving, onTap: _confirm),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Glow extends StatelessWidget {
  const _Glow({required this.color, required this.size, required this.left, required this.top});
  final Color color;
  final double size;
  final double left;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left - size / 2,
      top: top - size / 2,
      child: IgnorePointer(
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: RadialGradient(colors: [color, color.withAlpha(0)]),
          ),
        ),
      ),
    );
  }
}

/// Thẻ chọn ngôn ngữ. Khi chọn: phóng to + viền gradient + phát sáng + hiện dấu tích.
/// Thẻ còn lại thu nhỏ và mờ đi.
class _LangOption extends StatefulWidget {
  const _LangOption({
    required this.code,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.dimmed,
    required this.onTap,
  });
  final String code;
  final String title;
  final String subtitle;
  final bool selected;
  final bool dimmed;
  final VoidCallback onTap;

  @override
  State<_LangOption> createState() => _LangOptionState();
}

class _LangOptionState extends State<_LangOption> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    const dur = Duration(milliseconds: 380);
    const curve = Curves.easeOutBack;
    final scale = widget.selected ? 1.05 : (widget.dimmed ? 0.95 : (_hover ? 1.02 : 1.0));

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: scale,
          duration: dur,
          curve: curve,
          child: AnimatedOpacity(
            opacity: widget.dimmed ? 0.45 : 1,
            duration: dur,
            // Lớp ngoài = viền (gradient khi được chọn)
            child: AnimatedContainer(
              duration: dur,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: LinearGradient(
                  colors: widget.selected
                      ? const [AppColors.accent, AppColors.accent2]
                      : [
                          _hover ? const Color(0x664FD1C5) : AppColors.border,
                          _hover ? const Color(0x667C83FF) : AppColors.border,
                        ],
                ),
                boxShadow: [
                  BoxShadow(
                    color: widget.selected ? const Color(0x554FD1C5) : const Color(0x00000000),
                    blurRadius: widget.selected ? 36 : 0,
                    spreadRadius: widget.selected ? 2 : 0,
                  ),
                ],
              ),
              child: AnimatedContainer(
                duration: dur,
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                decoration: BoxDecoration(
                  color: widget.selected ? const Color(0xFF141C38) : AppColors.bg2,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    AnimatedContainer(
                      duration: dur,
                      width: 60,
                      height: 60,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: widget.selected
                            ? const LinearGradient(colors: [AppColors.accent, AppColors.accent2])
                            : null,
                        color: widget.selected ? null : const Color(0x14FFFFFF),
                      ),
                      child: Text(
                        widget.code,
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                          color: widget.selected ? AppColors.bg : AppColors.accent,
                        ),
                      ),
                    ),
                    const SizedBox(width: 18),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.title,
                              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                          const SizedBox(height: 4),
                          Text(widget.subtitle,
                              style: const TextStyle(fontSize: 14, color: AppColors.muted)),
                        ],
                      ),
                    ),
                    // Dấu tích bật ra khi được chọn
                    AnimatedScale(
                      scale: widget.selected ? 1 : 0,
                      duration: const Duration(milliseconds: 450),
                      curve: Curves.elasticOut,
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColors.accent,
                        ),
                        child: const Icon(Icons.check_rounded, size: 20, color: AppColors.bg),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Nút xác nhận: ẩn khi chưa chọn, trượt lên khi đã chọn; chữ đổi theo ngôn ngữ đang chọn.
class _ConfirmButton extends StatelessWidget {
  const _ConfirmButton({required this.lang, required this.loading, required this.onTap});
  final Lang? lang;
  final bool loading;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final visible = lang != null;
    final label = lang == Lang.en ? 'Continue' : 'Tiếp tục';
    const dur = Duration(milliseconds: 400);

    return AnimatedSlide(
      offset: visible ? Offset.zero : const Offset(0, 0.6),
      duration: dur,
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: visible ? 1 : 0,
        duration: dur,
        child: IgnorePointer(
          ignoring: !visible,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(999),
              child: Ink(
                padding: const EdgeInsets.symmetric(horizontal: 34, vertical: 16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(999),
                  gradient: const LinearGradient(colors: [AppColors.accent, AppColors.accent2]),
                  boxShadow: const [BoxShadow(color: Color(0x444FD1C5), blurRadius: 24)],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 250),
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
                              .animate(anim),
                          child: child,
                        ),
                      ),
                      child: Text(
                        label,
                        key: ValueKey(label),
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.w700, color: AppColors.bg),
                      ),
                    ),
                    const SizedBox(width: 10),
                    loading
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2.4, color: AppColors.bg),
                          )
                        : const Icon(Icons.arrow_forward_rounded, size: 20, color: AppColors.bg),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
