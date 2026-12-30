import 'package:flutter/material.dart';

import '/core/infrastructure/links/external_link_opener.dart';
import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/services/data/onsai_service_content.dart';
import '/shared/design/site_components.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';

class OnsaiServicePage extends StatelessWidget {
  const OnsaiServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Column(
      children: const [
        _OnsaiHeroSection(),
        _OnsaiScreenshotsSection(),
        _OnsaiVoiceVideoSection(),
        _OnsaiEcosystemSection(),
        _OnsaiClosingSection(),
      ],
    );
  }
}

class _OnsaiHeroSection extends StatelessWidget {
  const _OnsaiHeroSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return PageHero(
      eyebrow: LocalizationService.pick(
        ko: '서비스 · E2EE 보안 메신저',
        en: 'Service · E2EE Messenger',
      ),
      title: LocalizationService.pick(
        ko: '사람과 AI가 함께하는\n종단간 암호화 메신저, onsai',
        en: 'End-to-end encrypted messaging for humans and AI, onsai',
      ),
      lead: LocalizationService.pick(
        ko: '소중한 사람과의 1:1·단체 대화와 음성·화상 통화를 MLS 기반 종단간 암호화(E2EE)로 지키면서, 필요한 AI 페르소나를 친구처럼 추가하고 나만의 AI를 공유할 수 있습니다.',
        en: 'Keep 1:1 and group chats plus voice and video calls private with MLS-based E2EE, while adding AI personas into the same conversation list.',
      ),
      secondaryLabel: LocalizationService.pick(
        ko: 'onsai 바로가기 →',
        en: 'Visit onsai →',
      ),
      onSecondaryTap: () => openExternalUrl(OnsaiServiceContent.webUrl),
    );
  }
}

class _OnsaiScreenshotsSection extends StatelessWidget {
  const _OnsaiScreenshotsSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final screenshots = OnsaiServiceContent.screenshots;
    final links = OnsaiServiceContent.externalLinks;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '실제 서비스 화면',
              en: 'Live platform screenshots',
            ),
            style: siteTextStyle(
              fontSize: siteSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '모바일 메신저 앱과 웹 AI 관리 포털이 하나로 이어집니다.',
              en: 'Mobile E2EE messaging paired with a web portal for managing AI personas.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 36),
          if (responsive.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < screenshots.length; i++) ...[
                  if (i > 0) const SizedBox(height: 24),
                  _ScreenshotFrame(item: screenshots[i]),
                ],
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < screenshots.length; i++) ...[
                    if (i > 0) const SizedBox(width: 24),
                    Expanded(child: _ScreenshotFrame(item: screenshots[i])),
                  ],
                ],
              ),
            ),
          const SizedBox(height: 32),
          Wrap(
            spacing: 24,
            runSpacing: 12,
            children: [
              for (final link in links)
                TextLinkArrow(
                  label: link.label,
                  onTap: () => openExternalUrl(link.url),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ScreenshotFrame extends StatelessWidget {
  const _ScreenshotFrame({required this.item});

  final ServiceScreenshotData item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: SiteColors.cream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SiteColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Container(
              decoration: BoxDecoration(
                color: SiteColors.surface,
                border: Border.all(color: SiteColors.line),
                borderRadius: BorderRadius.circular(10),
              ),
              child: AspectRatio(
                aspectRatio: 16 / 10,
                child: Image.asset(
                  item.assetPath,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            item.title,
            style: siteTextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            item.caption,
            style: siteTextStyle(
              fontSize: 14,
              color: SiteColors.muted,
              height: 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnsaiVoiceVideoSection extends StatelessWidget {
  const _OnsaiVoiceVideoSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final features = OnsaiServiceContent.callFeatures;

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '음성 · 화상 통화 상세 기능',
              en: 'Encrypted voice & video calling',
            ),
            style: siteTextStyle(
              fontSize: siteSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '텍스트 채팅뿐 아니라 실시간 음성·화상 통화까지 종단간 암호화 경계 안에서 안전하게 제공합니다.',
              en: 'Real-time voice and HD video calls stay protected inside the same end-to-end encrypted boundary.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 36),
          if (responsive.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < features.length; i++) ...[
                  if (i > 0) const SizedBox(height: 16),
                  _FeatureCard(feature: features[i]),
                ],
              ],
            )
          else
            Column(
              children: [
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _FeatureCard(feature: features[0])),
                      const SizedBox(width: 20),
                      Expanded(child: _FeatureCard(feature: features[1])),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _FeatureCard(feature: features[2])),
                      const SizedBox(width: 20),
                      Expanded(child: _FeatureCard(feature: features[3])),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({required this.feature});

  final ServiceFeatureCardData feature;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: SiteColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: SiteColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            feature.number,
            style: siteBrandTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            feature.title,
            style: siteTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            feature.description,
            style: siteTextStyle(
              fontSize: 15,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnsaiEcosystemSection extends StatelessWidget {
  const _OnsaiEcosystemSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final pillars = OnsaiServiceContent.ecosystemPillars;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: 'AI 페르소나 · 웹훅 생태계',
              en: 'AI persona & webhook ecosystem',
            ),
            style: siteTextStyle(
              fontSize: siteSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '직접 만든 AI를 메신저에 연결해 나만 쓰거나 모두에게 공개할 수 있습니다.',
              en: 'Connect custom AI agents to onsai for private use or public sharing.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 36),
          if (responsive.isBrowser)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < pillars.length; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(child: _PillarColumn(pillar: pillars[i])),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < pillars.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  _PillarColumn(pillar: pillars[i]),
                ],
              ],
            ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 24,
            runSpacing: 12,
            children: [
              TextLinkArrow(
                label: LocalizationService.pick(
                  ko: '← 서비스 전체 보기',
                  en: '← All Services',
                ),
                onTap: RouteManager.toServices,
              ),
              TextLinkArrow(
                label: LocalizationService.pick(
                  ko: '하이브마당 보기 →',
                  en: 'Explore Hive Madang →',
                ),
                onTap: RouteManager.toHiveService,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _PillarColumn extends StatelessWidget {
  const _PillarColumn({required this.pillar});

  final ServiceFeatureCardData pillar;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 18),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: SiteColors.ink, width: 2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            pillar.number,
            style: siteBrandTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            pillar.title,
            style: siteTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            pillar.description,
            style: siteTextStyle(
              fontSize: 15,
              color: SiteColors.muted,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _OnsaiClosingSection extends StatelessWidget {
  const _OnsaiClosingSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return ClosingCtaSection(
      title: LocalizationService.pick(
        ko: '온사이 기반 팀 메신저나 AI 연동이 궁금하신가요?',
        en: 'Interested in onsai integrations or team deployments?',
      ),
      subtitle: LocalizationService.pick(
        ko: '사내 에이전트 웹훅 연동이나 보안 메신저 도입에 대해 편하게 문의해 주세요.',
        en: 'Reach out to discuss custom AI webhook integrations or private messaging deployments.',
      ),
    );
  }
}
