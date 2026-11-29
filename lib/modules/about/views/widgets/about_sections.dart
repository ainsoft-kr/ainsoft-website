import 'package:flutter/material.dart';

import '/modules/about/controllers/about_view_model.dart';
import '/modules/about/data/about_content.dart';
import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/assets.dart';
import '/shared/design/editorial_primitives.dart';

class AboutHeroSection extends StatelessWidget {
  const AboutHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return EditorialPageHero(
      eyebrow: LocalizationService.pick(ko: '회사 소개', en: 'About'),
      title: LocalizationService.pick(
        ko: '현장에서 바로 쓰는 운영 자동화와\nAI 시스템을 만듭니다',
        en: 'Practical ops automation and AI systems built for real teams',
      ),
      lead: LocalizationService.pick(
        ko: 'AINSOFT는 복잡한 운영 환경에서도 팀이 더 빠르게 판단하고 안전하게 실행할 수 있도록 자체 제품과 현장 맞춤 AI 구축 서비스를 제공합니다.',
        en: 'AINSOFT builds embedded products and custom AI systems that help operations and engineering teams decide faster and execute safely.',
      ),
      showContactCta: false,
    );
  }
}

class AboutWaysOfWorkingSection extends StatelessWidget {
  const AboutWaysOfWorkingSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final items = AboutViewModel().waysOfWorking;

    return EditorialSectionBand(
      backgroundColor: EditorialColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(ko: '일하는 방식', en: 'How we work'),
            style: editorialTextStyle(
              fontSize: editorialSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: EditorialColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '제품 설명보다 실제 현장에 안착하는 구조를 더 중요하게 봅니다.',
              en: 'We prioritize deployable systems that stick in daily operations over slideware.',
            ),
            style: editorialTextStyle(
              fontSize: 17,
              color: EditorialColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isBrowser)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(child: _WayOfWorkingColumn(item: items[i])),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  _WayOfWorkingColumn(item: items[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _WayOfWorkingColumn extends StatelessWidget {
  const _WayOfWorkingColumn({required this.item});

  final WayOfWorkingData item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 18),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: EditorialColors.ink, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.number,
            style: editorialProductNameStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.title,
            style: editorialTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: EditorialColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            item.description,
            style: editorialTextStyle(
              fontSize: 15,
              color: EditorialColors.muted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class AboutFounderSection extends StatelessWidget {
  const AboutFounderSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final profile = AboutViewModel().founderProfile;

    final portrait = ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: AspectRatio(
        aspectRatio: 4 / 5,
        child: Image.asset(
          AssetsManager.founderPortraitPath,
          fit: BoxFit.cover,
          semanticLabel: profile.name,
        ),
      ),
    );

    final details = _FounderDetails(profile: profile);

    return EditorialSectionBand(
      backgroundColor: EditorialColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(ko: '대표 소개', en: 'Founder'),
            style: editorialTextStyle(
              fontSize: editorialSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: EditorialColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 36),
          if (responsive.isBrowser)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 280, child: portrait),
                const SizedBox(width: 48),
                Expanded(child: details),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 260),
                  child: portrait,
                ),
                const SizedBox(height: 28),
                details,
              ],
            ),
        ],
      ),
    );
  }
}

class _FounderDetails extends StatelessWidget {
  const _FounderDetails({required this.profile});

  final FounderProfileData profile;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          profile.name,
          style: editorialTextStyle(
            fontSize: 28,
            fontWeight: FontWeight.w800,
            color: EditorialColors.ink,
            height: 1.25,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          '${profile.role} · ${profile.location}',
          style: editorialTextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: EditorialColors.muted,
            height: 1.5,
          ),
        ),
        const SizedBox(height: 20),
        for (var i = 0; i < profile.bioParagraphs.length; i++) ...[
          if (i > 0) const SizedBox(height: 12),
          Text(
            profile.bioParagraphs[i],
            style: editorialTextStyle(
              fontSize: 16,
              color: EditorialColors.ink2,
              height: isKorean ? 1.65 : 1.6,
            ),
          ),
        ],
        const SizedBox(height: 28),
        const Divider(height: 1, color: EditorialColors.line),
        const SizedBox(height: 24),
        for (var i = 0; i < profile.experiences.length; i++) ...[
          if (i > 0) const SizedBox(height: 18),
          _ExperienceRow(
            label: profile.experiences[i].label,
            detail: profile.experiences[i].detail,
          ),
        ],
        const SizedBox(height: 18),
        _ExperienceRow(
          label: profile.educationLabel,
          detail: profile.education,
        ),
      ],
    );
  }
}

class _ExperienceRow extends StatelessWidget {
  const _ExperienceRow({required this.label, required this.detail});

  final String label;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: editorialTextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: EditorialColors.muted,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          detail,
          style: editorialTextStyle(
            fontSize: 15,
            color: EditorialColors.ink,
            height: 1.55,
          ),
        ),
      ],
    );
  }
}

class AboutClosingCtaSection extends StatelessWidget {
  const AboutClosingCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return EditorialClosingCtaSection(
      title: LocalizationService.pick(
        ko: '도입 검토나 기술 상담이 필요하시면 편하게 연락해 주세요',
        en: 'Reach out to discuss your operations or AI roadmap',
      ),
      subtitle: LocalizationService.pick(
        ko: '현재 환경과 해결하고 싶은 과제를 공유해 주시면 직접 검토 후 1영업일 이내에 회신드립니다.',
        en: 'Share your current setup and goals — we review every inquiry directly and reply within one business day.',
      ),
    );
  }
}
