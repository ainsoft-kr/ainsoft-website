import 'package:flutter/material.dart';

import '/modules/contact/controllers/contact_view_model.dart';
import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/editorial_primitives.dart';
import 'widgets/contact_form_section.dart';
import 'widgets/contact_sections.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key, this.viewModel});

  final ContactViewModel? viewModel;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final gutter = responsive.isMobile ? 16.0 : 32.0;

    return Column(
      children: [
        EditorialPageHero(
          eyebrow: LocalizationService.pick(ko: '도입 문의', en: 'Contact'),
          title: LocalizationService.pick(
            ko: '운영 자동화·AI 도입 상담',
            en: 'Start a conversation',
          ),
          lead: LocalizationService.pick(
            ko: '현재 업무 흐름이나 검토 중인 과제를 남겨주시면, 확인 후 1영업일 이내에 답변드립니다.',
            en: 'Tell us about your workflow or project — we review every inquiry and reply within 1 business day.',
          ),
          showContactCta: false,
          compact: true,
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            gutter,
            responsive.isMobile ? 12 : 16,
            gutter,
            responsive.isMobile ? 20 : 32,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1120),
              child: responsive.isBrowser
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          flex: 7,
                          child: ContactFormSection(viewModel: viewModel),
                        ),
                        const SizedBox(width: 28),
                        const Expanded(flex: 5, child: ContactDirectPanel()),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        ContactFormSection(viewModel: viewModel),
                        const SizedBox(height: 24),
                        const ContactDirectPanel(),
                      ],
                    ),
            ),
          ),
        ),
      ],
    );
  }
}
