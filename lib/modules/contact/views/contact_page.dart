import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/modules/contact/controllers/contact_view_model.dart';
import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';
import 'widgets/contact_form_section.dart';
import 'widgets/contact_sections.dart';

const _ink = Color(0xFF0F2A2B);
const _muted = Color(0xFF536D6D);
const _cream = Color(0xFFF7F2EA);

class ContactPage extends StatelessWidget {
  const ContactPage({super.key, this.viewModel});

  final ContactViewModel? viewModel;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = responsive.isMobile
        ? 30.0
        : responsive.isTablet
        ? 36.0
        : 42.0;

    TextStyle textStyle({
      required double fontSize,
      FontWeight fontWeight = FontWeight.w400,
      Color color = _ink,
      double? height,
    }) {
      if (isKorean) {
        return TextStyle(
          fontFamily: 'Noto Sans KR',
          fontFamilyFallback: appFontFallback,
          fontSize: fontSize,
          fontWeight: fontWeight,
          color: color,
          height: height,
        );
      }
      return GoogleFonts.dmSans(
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      ).copyWith(fontFamilyFallback: appFontFallback);
    }

    return Container(
      width: double.infinity,
      color: _cream,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              responsive.isMobile ? 16 : 32,
              responsive.isBrowser ? 56 : 36,
              responsive.isMobile ? 16 : 32,
              responsive.isBrowser ? 104 : 72,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  LocalizationService.pick(ko: '도입 문의', en: 'Contact'),
                  style: textStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: _muted,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  LocalizationService.pick(
                    ko: '운영 자동화·AI 도입 상담',
                    en: 'Start a conversation',
                  ),
                  style: textStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.w800,
                    color: _ink,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 640),
                  child: Text(
                    LocalizationService.pick(
                      ko: '현재 업무 흐름이나 검토 중인 과제를 남겨주시면, 확인 후 1영업일 이내에 답변드립니다.',
                      en: 'Tell us about your workflow or project — we review every inquiry and reply within 1 business day.',
                    ),
                    style: textStyle(
                      fontSize: 17,
                      color: _muted,
                      height: isKorean ? 1.6 : 1.55,
                    ),
                  ),
                ),
                const SizedBox(height: 36),
                if (responsive.isBrowser)
                  Row(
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
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ContactFormSection(viewModel: viewModel),
                      const SizedBox(height: 24),
                      const ContactDirectPanel(),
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
