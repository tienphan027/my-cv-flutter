import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../i18n.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.onNavigate});
  final void Function(String id) onNavigate;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final small = size.width < 600;
    final statWidth = small ? (size.width - 40 - 16) / 2 : 180.0;

    return ConstrainedBox(
      constraints: BoxConstraints(minHeight: size.height - 64),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 60),
          child: MaxWidth(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Reveal(child: Text(context.t(S.hello), style: mono.copyWith(fontSize: 16))),
                const SizedBox(height: 12),
                Reveal(
                  delay: 100,
                  child: Text(
                    Profile.name,
                    style: TextStyle(
                      fontSize: small ? 46 : 76,
                      fontWeight: FontWeight.w800,
                      height: 1.1,
                      letterSpacing: -1,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Reveal(
                  delay: 200,
                  child: ShaderMask(
                    blendMode: BlendMode.srcIn,
                    shaderCallback: (rect) =>
                        const LinearGradient(colors: [AppColors.accent, AppColors.accent2])
                            .createShader(rect),
                    child: Text(
                      Profile.role,
                      style: TextStyle(fontSize: small ? 28 : 42, fontWeight: FontWeight.w700),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Reveal(
                  delay: 300,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 640),
                    child: Text(
                      '${Profile.tagline} · ${context.t(S.heroLead)}',
                      style: const TextStyle(fontSize: 18, color: AppColors.muted, height: 1.6),
                    ),
                  ),
                ),
                const SizedBox(height: 32),
                Reveal(
                  delay: 400,
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      PillButton(label: context.t(S.ctaContact), primary: true, onTap: () => onNavigate('contact')),
                      PillButton(label: context.t(S.ctaExperience), onTap: () => onNavigate('experience')),
                      if (Profile.github.isNotEmpty)
                        PillButton(label: 'GitHub', onTap: () => openUrl(Profile.github)),
                      if (Profile.cvFile.isNotEmpty)
                        PillButton(
                          label: context.t(S.ctaDownloadCv),
                          onTap: () => openUrl(Uri.base.resolve(Profile.cvFile).toString()),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 56),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: [
                    for (var i = 0; i < stats.length; i++)
                      SizedBox(
                        width: statWidth,
                        child: Reveal(
                          delay: 500 + i * 80,
                          child: AppCard(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(stats[i].value,
                                    style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.accent)),
                                const SizedBox(height: 4),
                                Text(context.t(stats[i].label),
                                    style: const TextStyle(fontSize: 13.5, color: AppColors.muted)),
                              ],
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
