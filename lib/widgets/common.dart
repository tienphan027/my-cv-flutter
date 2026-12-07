import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme.dart';
import 'reveal.dart';

Future<void> openUrl(String url) async {
  await launchUrl(Uri.parse(url), webOnlyWindowName: url.startsWith('http') ? '_blank' : '_self');
}

/// Giới hạn chiều rộng nội dung (giống .container trong CSS)
class MaxWidth extends StatelessWidget {
  const MaxWidth({super.key, required this.child, this.maxWidth = 1080});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child),
      ),
    );
  }
}

/// Khung chung cho mỗi section: số thứ tự + tiêu đề + nội dung
class Section extends StatelessWidget {
  const Section({super.key, required this.number, required this.title, required this.child});
  final String number;
  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    final small = MediaQuery.sizeOf(context).width < 600;
    return Padding(
      padding: EdgeInsets.symmetric(vertical: small ? 56 : 90),
      child: MaxWidth(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Reveal(
              child: Row(
                children: [
                  Text(number, style: monoOf(pal).copyWith(fontSize: 16)),
                  const SizedBox(width: 14),
                  Flexible(
                    child: Text(title,
                        style: TextStyle(fontSize: small ? 24 : 30, fontWeight: FontWeight.w700)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(height: 1, width: 300, color: pal.border),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 36),
            child,
          ],
        ),
      ),
    );
  }
}

/// Thẻ có viền, nhấc nhẹ lên khi rê chuột
class AppCard extends StatefulWidget {
  const AppCard({super.key, required this.child, this.padding = const EdgeInsets.all(24)});
  final Widget child;
  final EdgeInsets padding;

  @override
  State<AppCard> createState() => _AppCardState();
}

class _AppCardState extends State<AppCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        transform: Matrix4.translationValues(0, _hover ? -3 : 0, 0),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: pal.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _hover ? pal.hoverBorder : pal.border),
        ),
        child: widget.child,
      ),
    );
  }
}

class Tag extends StatelessWidget {
  const Tag(this.label, {super.key, this.secondary = false});
  final String label;
  final bool secondary;

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    final fg = secondary ? pal.tag2Fg : pal.accent;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: secondary ? 10 : 12, vertical: secondary ? 3 : 5),
      decoration: BoxDecoration(
        color: secondary ? pal.tag2Bg : pal.accentSoft,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: secondary ? pal.tag2Line : pal.accentLine),
      ),
      child: Text(label, style: TextStyle(fontSize: secondary ? 12.5 : 13.5, color: fg)),
    );
  }
}

class Tags extends StatelessWidget {
  const Tags(this.items, {super.key, this.secondary = false});
  final List<String> items;
  final bool secondary;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [for (final t in items) Tag(t, secondary: secondary)],
    );
  }
}

/// Nút bo tròn: primary = nền gradient, còn lại = viền
class PillButton extends StatelessWidget {
  const PillButton({super.key, required this.label, required this.onTap, this.primary = false});
  final String label;
  final VoidCallback onTap;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    final radius = BorderRadius.circular(999);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: Ink(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 13),
          decoration: BoxDecoration(
            borderRadius: radius,
            gradient: primary
                ? LinearGradient(colors: [pal.accent, pal.accent2])
                : null,
            border: primary ? null : Border.all(color: pal.border),
          ),
          child: Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: primary ? pal.onAccent : pal.text,
            ),
          ),
        ),
      ),
    );
  }
}

/// Lưới tự co số cột theo bề rộng màn hình
class ResponsiveGrid extends StatelessWidget {
  const ResponsiveGrid({super.key, required this.children, this.maxColumns = 3, this.gap = 20});
  final List<Widget> children;
  final int maxColumns;
  final double gap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      var cols = c.maxWidth >= 860 ? 3 : (c.maxWidth >= 600 ? 2 : 1);
      if (cols > maxColumns) cols = maxColumns;
      final itemWidth = (c.maxWidth - gap * (cols - 1)) / cols;
      return Wrap(
        spacing: gap,
        runSpacing: gap,
        children: [
          for (var i = 0; i < children.length; i++)
            SizedBox(width: itemWidth, child: Reveal(delay: (i % cols) * 80, child: children[i])),
        ],
      );
    });
  }
}
