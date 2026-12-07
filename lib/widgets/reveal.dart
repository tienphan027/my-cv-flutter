import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

/// Hiện dần (fade + trượt lên) khi phần tử được cuộn tới.
class Reveal extends StatefulWidget {
  const Reveal({super.key, required this.child, this.delay = 0});
  final Widget child;
  final int delay; // mili-giây

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 650));
  ScrollPosition? _position;
  bool _started = false;
  double _viewHeight = 800;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _viewHeight = MediaQuery.sizeOf(context).height;
    if (MediaQuery.disableAnimationsOf(context)) {
      _started = true;
      _c.value = 1;
    }
    final p = Scrollable.maybeOf(context)?.position;
    if (p != _position) {
      _position?.removeListener(_check);
      _position = p;
      _position?.addListener(_check);
    }
    SchedulerBinding.instance.addPostFrameCallback((_) => _check());
  }

  void _check() {
    if (_started || !mounted) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize || !box.attached) return;
    final top = box.localToGlobal(Offset.zero).dy;
    if (top < _viewHeight * 0.92) {
      _started = true;
      _position?.removeListener(_check);
      Future.delayed(Duration(milliseconds: widget.delay), () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _position?.removeListener(_check);
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      child: widget.child,
      builder: (context, child) {
        final v = Curves.easeOutCubic.transform(_c.value);
        return Opacity(
          opacity: v,
          child: Transform.translate(offset: Offset(0, 24 * (1 - v)), child: child),
        );
      },
    );
  }
}
