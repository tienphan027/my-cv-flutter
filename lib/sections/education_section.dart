import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../i18n.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    return Section(
      number: '05',
      title: context.t(S.titleEducation),
      child: ResponsiveGrid(
        maxColumns: 2,
        children: [
          for (final e in education)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.t(e.period), style: monoOf(pal).copyWith(fontSize: 13.5)),
                  const SizedBox(height: 8),
                  Text(context.t(e.school), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(context.t(e.major), style: TextStyle(color: pal.muted)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
