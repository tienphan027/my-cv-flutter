import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../i18n.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final pal = context.pal;
    return Section(
      number: '01',
      title: context.t(S.titleAbout),
      child: Reveal(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Text(context.t(Profile.summary), style: TextStyle(fontSize: 17, height: 1.7)),
            ),
            const SizedBox(height: 24),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                for (final f in Profile.focus)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: pal.card,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(color: pal.border),
                    ),
                    child: Text(context.t(f)),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
