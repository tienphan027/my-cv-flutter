import 'package:flutter/material.dart';

import 'data/cv_data.dart';
import 'data/strings.dart';
import 'i18n.dart';
import 'sections/about_section.dart';
import 'sections/contact_section.dart';
import 'sections/education_section.dart';
import 'sections/experience_section.dart';
import 'sections/hero_section.dart';
import 'sections/projects_section.dart';
import 'sections/skills_section.dart';
import 'theme.dart';
import 'widgets/common.dart';

class NavItem {
  final String id;
  final Tr label;
  const NavItem(this.id, this.label);
}

const navItems = [
  NavItem('about', S.navAbout),
  NavItem('skills', S.navSkills),
  NavItem('experience', S.navExperience),
  NavItem('projects', S.navProjects),
  NavItem('education', S.navEducation),
  NavItem('contact', S.navContact),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key, this.initialSection = ''});
  final String initialSection;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();

  // Mỗi section có một key (tương đương id="..." bên HTML) để cuộn tới đúng chỗ
  final Map<String, GlobalKey> _keys = {
    'hero': GlobalKey(),
    for (final n in navItems) n.id: GlobalKey(),
  };
  String _active = 'hero';

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_updateActive);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_keys.containsKey(widget.initialSection)) scrollTo(widget.initialSection);
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void scrollTo(String id) {
    final ctx = _keys[id]?.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(
      ctx,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOutCubic,
    );
  }

  /// Tô sáng mục menu ứng với section đang xem
  void _updateActive() {
    var current = 'hero';
    for (final e in _keys.entries) {
      final box = e.value.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) continue;
      if (box.localToGlobal(Offset.zero).dy <= 200) current = e.key;
    }
    if (current != _active) setState(() => _active = current);
  }

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    final mobile = MediaQuery.sizeOf(context).width < 960;

    return Scaffold(
      endDrawer: mobile
          ? Drawer(
              backgroundColor: pal.bg2,
              child: SafeArea(
                child: ListView(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  children: [
                    for (final n in navItems)
                      Builder(
                        builder: (ctx) => ListTile(
                          title: Text(context.t(n.label)),
                          selected: _active == n.id,
                          selectedColor: pal.accent,
                          onTap: () {
                            Navigator.of(ctx).pop();
                            scrollTo(n.id);
                          },
                        ),
                      ),
                  ],
                ),
              ),
            )
          : null,
      body: Column(
        children: [
          _NavBar(active: _active, mobile: mobile, onTap: scrollTo),
          Expanded(
            child: SingleChildScrollView(
              controller: _scroll,
              child: Column(
                children: [
                  HeroSection(key: _keys['hero'], onNavigate: scrollTo),
                  AboutSection(key: _keys['about']),
                  SkillsSection(key: _keys['skills']),
                  ExperienceSection(key: _keys['experience']),
                  ProjectsSection(key: _keys['projects']),
                  EducationSection(key: _keys['education']),
                  ContactSection(key: _keys['contact']),
                  const _Footer(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  const _NavBar({required this.active, required this.mobile, required this.onTap});
  final String active;
  final bool mobile;
  final void Function(String id) onTap;

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: pal.bg,
        border: Border(bottom: BorderSide(color: pal.border)),
      ),
      child: MaxWidth(
        child: Row(
          children: [
            InkWell(
              onTap: () => onTap('hero'),
              child: Text.rich(
                TextSpan(
                  text: 'PT',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                  children: [TextSpan(text: '.', style: TextStyle(color: pal.accent))],
                ),
              ),
            ),
            const Spacer(),
            if (mobile) ...[
              const ThemeToggleButton(),
              const SizedBox(width: 8),
              const LangSwitch(),
              const SizedBox(width: 4),
              IconButton(
                icon: const Icon(Icons.menu),
                onPressed: () => Scaffold.of(context).openEndDrawer(),
              ),
            ] else ...[
              for (final n in navItems)
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: _NavLink(
                    label: context.t(n.label),
                    active: active == n.id,
                    onTap: () => onTap(n.id),
                  ),
                ),
              const SizedBox(width: 16),
              const ThemeToggleButton(),
              const SizedBox(width: 8),
              const LangSwitch(),
            ],
          ],
        ),
      ),
    );
  }
}

class _NavLink extends StatelessWidget {
  const _NavLink({required this.label, required this.active, required this.onTap});
  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(999),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
        decoration: BoxDecoration(
          color: active ? pal.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(fontSize: 14.5, color: active ? pal.onAccent : pal.muted),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  const _Footer();

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(border: Border(top: BorderSide(color: pal.border))),
      child: Text(
        '© ${DateTime.now().year} ${Profile.name} · ${context.t(S.builtWith)}',
        textAlign: TextAlign.center,
        style: TextStyle(color: pal.muted, fontSize: 13.5),
      ),
    );
  }
}

/// Nút chọn ngôn ngữ: [ VI | EN ]
class LangSwitch extends StatelessWidget {
  const LangSwitch({super.key});

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    final current = context.lang;
    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: pal.border),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final l in Lang.values)
            Semantics(
              button: true,
              selected: l == current,
              label: l == Lang.vi ? 'Tiếng Việt' : 'English',
              child: InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: () => context.setLang(l),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    gradient: l == current
                        ? LinearGradient(colors: [pal.accent, pal.accent2])
                        : null,
                  ),
                  child: Text(
                    l.name.toUpperCase(),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: l == current ? pal.onAccent : pal.muted,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
