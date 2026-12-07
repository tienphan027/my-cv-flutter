import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      number: '04',
      title: 'Dự án tiêu biểu',
      child: ResponsiveGrid(
        maxColumns: 2,
        children: [
          for (final p in projects)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.org, style: const TextStyle(fontSize: 13, color: AppColors.muted)),
                  const SizedBox(height: 4),
                  Text(p.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  Text(p.blurb, style: const TextStyle(color: AppColors.muted, height: 1.6)),
                  const SizedBox(height: 14),
                  Tags(p.tags, secondary: true),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
