import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/modules/contact/data/contact_content.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';

const _ink = Color(0xFF0F2A2B);
const _ink2 = Color(0xFF224142);
const _muted = Color(0xFF536D6D);
const _sand = Color(0xFFEFE6D8);
const _surface = Color(0xFFFFFFFF);
const _line = Color(0x140F2A2B);
const _shadow = Color(0x140F2A2B);

TextStyle _panelTextStyle({
  required double fontSize,
  FontWeight fontWeight = FontWeight.w400,
  Color color = _ink,
  double? height,
}) {
  if (LocalizationService.isKorean) {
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

class ContactDirectPanel extends StatelessWidget {
  const ContactDirectPanel({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final checklist = <({String number, String title, String description})>[
      (
        number: '01',
        title: LocalizationService.pick(ko: '적용 업무', en: 'Target workflow'),
        description: LocalizationService.pick(
          ko: '자동화하거나 AI를 적용하려는 반복 업무나 장애 대응 흐름',
          en: 'The recurring operational task or incident flow you want to improve',
        ),
      ),
      (
        number: '02',
        title: LocalizationService.pick(ko: '현재 환경', en: 'Current environment'),
        description: LocalizationService.pick(
          ko: '사용 중인 도구(Slack, 이메일 등)와 온프레미스·보안 제약 조건',
          en: 'Existing tools (Slack, email, internal systems) and on-prem policies',
        ),
      ),
      (
        number: '03',
        title: LocalizationService.pick(ko: '희망 일정', en: 'Target timeline'),
        description: LocalizationService.pick(
          ko: '데모·PoC 검토 시기나 예상 도입 일정',
          en: 'When you plan to evaluate a demo, run a PoC, or deploy',
        ),
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _line),
            boxShadow: const [
              BoxShadow(
                color: _shadow,
                blurRadius: 30,
                offset: Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocalizationService.pick(ko: '직접 연락하기', en: 'Direct Contact'),
                style: _panelTextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
              const SizedBox(height: 16),
              _ContactChannelRow(
                label: LocalizationService.pick(ko: '이메일', en: 'Email'),
                value: ContactContent.directEmail,
              ),
              const SizedBox(height: 12),
              _ContactChannelRow(
                label: LocalizationService.pick(ko: '전화', en: 'Phone'),
                value: ContactContent.directPhone,
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: _sand,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  LocalizationService.pick(
                    ko: '확인 후 1영업일 이내 회신',
                    en: 'Reply within 1 business day',
                  ),
                  style: _panelTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: _ink,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                LocalizationService.pick(
                  ko: '전라남도 나주시 그린로 154',
                  en: '154, Green-ro, Naju-si, Jeollanam-do, Republic of Korea',
                ),
                style: _panelTextStyle(
                  fontSize: 14,
                  color: _muted,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            color: _surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: _line),
            boxShadow: const [
              BoxShadow(
                color: _shadow,
                blurRadius: 30,
                offset: Offset(0, 16),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                LocalizationService.pick(
                  ko: '적어주시면 상담이 더 빨라집니다',
                  en: 'Helpful details to include',
                ),
                style: _panelTextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: _ink,
                ),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < checklist.length; i++) ...[
                if (i > 0) const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      checklist[i].number,
                      style: GoogleFonts.spaceGrotesk(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: _muted,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            checklist[i].title,
                            style: _panelTextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: _ink,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            checklist[i].description,
                            style: _panelTextStyle(
                              fontSize: 14,
                              color: _muted,
                              height: 1.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ContactChannelRow extends StatelessWidget {
  const _ContactChannelRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: _panelTextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w700,
            color: _muted,
          ),
        ),
        const SizedBox(height: 2),
        SelectableText(
          value,
          style: GoogleFonts.spaceGrotesk(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: _ink2,
          ).copyWith(fontFamilyFallback: appFontFallback),
        ),
      ],
    );
  }
}
