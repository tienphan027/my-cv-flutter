import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class EducationSection extends StatelessWidget {
  const EducationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Section(
      number: '05',
      title: 'Học vấn',
      child: ResponsiveGrid(
        maxColumns: 2,
        children: [
          for (final e in education)
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(e.period, style: mono.copyWith(fontSize: 13.5)),
                  const SizedBox(height: 8),
                  Text(e.school, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(e.major, style: const TextStyle(color: AppColors.muted)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
