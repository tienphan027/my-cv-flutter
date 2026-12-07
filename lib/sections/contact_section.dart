import 'package:flutter/material.dart';

import '../data/cv_data.dart';
import '../i18n.dart';
import '../data/strings.dart';
import '../theme.dart';
import '../widgets/common.dart';
import '../widgets/reveal.dart';

class _ContactItem {
  final String label;
  final String value;
  final String? href;
  const _ContactItem(this.label, this.value, [this.href]);
}

String _stripScheme(String url) => url.replaceFirst(RegExp(r'^https?://'), '');

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    final items = <_ContactItem>[
      _ContactItem(context.t(S.email), Profile.email, 'mailto:${Profile.email}'),
      if (Profile.phone.isNotEmpty)
        _ContactItem(context.t(S.phone), Profile.phone, 'tel:${Profile.phone.replaceAll(' ', '')}'),
      _ContactItem(context.t(S.address), context.t(Profile.location)),
      if (Profile.github.isNotEmpty) _ContactItem('GitHub', _stripScheme(Profile.github), Profile.github),
      if (Profile.linkedin.isNotEmpty)
        _ContactItem('LinkedIn', _stripScheme(Profile.linkedin), Profile.linkedin),
    ];

    return Section(
      number: '06',
      title: context.t(S.titleContact),
      child: Reveal(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: AppCard(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  Text(
                    context.t(S.contactLead),
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18, color: AppColors.muted, height: 1.6),
                  ),
                  const SizedBox(height: 24),
                  for (final it in items)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Wrap(
                        alignment: WrapAlignment.center,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 12,
                        children: [
                          Text(it.label, style: const TextStyle(color: AppColors.muted)),
                          InkWell(
                            onTap: it.href == null ? null : () => openUrl(it.href!),
                            child: Text(
                              it.value,
                              style: TextStyle(
                                color: it.href == null ? AppColors.text : AppColors.accent,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 24),
                  PillButton(
                    label: context.t(S.sendEmail),
                    primary: true,
                    onTap: () => openUrl('mailto:${Profile.email}'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
