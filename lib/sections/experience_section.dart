import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../i18n.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class ExperienceSection extends StatelessWidget {
  const ExperienceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      number: '03',
      title: context.t(S.titleExperience),
      // Đường kẻ dọc của timeline = viền trái của Container này
      child: Container(
        padding: const EdgeInsets.only(left: 28),
        decoration: const BoxDecoration(
          border: Border(left: BorderSide(color: AppColors.border, width: 2)),
        ),
        child: Column(
          children: [
            for (final job in experience)
              Padding(
                padding: const EdgeInsets.only(bottom: 28),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Reveal(child: _JobCard(job)),
                    const Positioned(left: -36, top: 26, child: _Dot()),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Dot extends StatelessWidget {
  const _Dot();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        color: AppColors.bg,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.accent, width: 3),
        boxShadow: const [BoxShadow(color: Color(0x264FD1C5), spreadRadius: 4)],
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard(this.job);
  final Job job;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.start,
            spacing: 16,
            runSpacing: 6,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(job.company, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(job.title, style: const TextStyle(color: AppColors.muted)),
                ],
              ),
              Text(context.t(job.period), style: mono.copyWith(fontSize: 13.5)),
            ],
          ),
          const SizedBox(height: 12),
          Text(context.t(job.description),
              style: const TextStyle(color: AppColors.muted, fontStyle: FontStyle.italic, height: 1.6)),
          const SizedBox(height: 8),
          for (final a in job.achievements)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    margin: const EdgeInsets.only(top: 9),
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(color: AppColors.accent, shape: BoxShape.circle),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(context.t(a), style: const TextStyle(height: 1.6))),
                ],
              ),
            ),
          const SizedBox(height: 16),
          Tags(job.tech, secondary: true),
        ],
      ),
    );
  }
}
