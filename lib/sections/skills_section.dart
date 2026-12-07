import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../i18n.dart';
import '../data/strings.dart';
import '../widgets/common.dart';

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      number: '02',
      title: context.t(S.titleSkills),
      child: ResponsiveGrid(
        children: [
          for (final s in skills)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.t(s.group), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 14),
                  Tags(s.items),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
