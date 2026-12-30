import 'package:flutter/material.dart';

import '/core/infrastructure/links/external_link_opener.dart';
import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/services/data/hive_service_content.dart';
import '/modules/services/data/onsai_service_content.dart';
import '/shared/design/site_components.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';

class HiveServicePage extends StatelessWidget {
  const HiveServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return const Column(
      children: [
        _HiveHeroSection(),
        _HiveScreenshotSection(),
        _HiveBlockchainSection(),
        _HiveFeaturesSection(),
        _HiveClosingSection(),
      ],
    );
  }
}

class _HiveHeroSection extends StatelessWidget {
  const _HiveHeroSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return PageHero(
      eyebrow: LocalizationService.pick(
        ko: '서비스 · Hive 한국어 커뮤니티',
        en: 'Service · Korean Hive Community',
      ),
      title: LocalizationService.pick(
        ko: '블로그·스레드·커뮤니티를 하나로,\n하이브마당 (Hive Madang)',
        en: 'Blogs, threads, and communities in one place — Hive Madang',
      ),
      lead: LocalizationService.pick(
        ko: '수수료 없는 탈중앙화 소셜 블록체인 Hive를 기반으로, 한국어 사용자가 블로그·스레드·커뮤니티를 가볍고 직관적으로 즐길 수 있도록 만든 웹 플랫폼입니다.',
        en: 'Built on the feeless decentralized Hive blockchain, Hive Madang brings blogs, threads, and topic communities together in a fast Korean-first web experience.',
      ),
      secondaryLabel: LocalizationService.pick(
        ko: '하이브마당 바로가기 →',
        en: 'Visit Hive Madang →',
      ),
      onSecondaryTap: () => openExternalUrl(HiveServiceContent.webUrl),
    );
  }
}

class _HiveScreenshotSection extends StatelessWidget {
  const _HiveScreenshotSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final shot = HiveServiceContent.homeScreenshot;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '실제 서비스 화면',
              en: 'Live platform screenshot',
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
              ko: '트렌딩 피드와 한국어 커뮤니티, 태그 탐색이 한 화면에 깔끔하게 정리되어 있습니다.',
              en: 'Trending feeds, Korean communities, and tag discovery organized in a single clean interface.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 36),
          Container(
            padding: EdgeInsets.all(responsive.isMobile ? 16 : 24),
            decoration: BoxDecoration(
              color: SiteColors.cream,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: SiteColors.line),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    decoration: BoxDecoration(
                      color: SiteColors.surface,
                      border: Border.all(color: SiteColors.line),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: AspectRatio(
                      aspectRatio: 16 / 10,
                      child: Image.asset(
                        shot.assetPath,
                        fit: BoxFit.cover,
                        alignment: Alignment.topCenter,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  shot.title,
                  style: siteTextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: SiteColors.ink,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  shot.caption,
                  style: siteTextStyle(
                    fontSize: 15,
                    color: SiteColors.muted,
                    height: 1.55,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          TextLinkArrow(
            label: LocalizationService.pick(
              ko: '하이브마당 웹 열기 →',
              en: 'Open Hive Madang Web →',
            ),
            onTap: () => openExternalUrl(HiveServiceContent.webUrl),
          ),
        ],
      ),
    );
  }
}

class _HiveBlockchainSection extends StatelessWidget {
  const _HiveBlockchainSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final features = HiveServiceContent.blockchainFeatures;

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: 'Hive 블록체인이란?',
              en: 'What is the Hive blockchain?',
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
              ko: '하이브마당은 Web3 소셜과 콘텐츠 생태계를 위해 설계된 고성능 DPoS 블록체인 Hive 위에서 동작합니다.',
              en: 'Hive Madang runs on Hive, a fast DPoS blockchain engineered for feeless Web3 social applications and creator ownership.',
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
                  _BlockchainCard(feature: features[i]),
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
                      Expanded(child: _BlockchainCard(feature: features[0])),
                      const SizedBox(width: 20),
                      Expanded(child: _BlockchainCard(feature: features[1])),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: _BlockchainCard(feature: features[2])),
                      const SizedBox(width: 20),
                      Expanded(child: _BlockchainCard(feature: features[3])),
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

class _BlockchainCard extends StatelessWidget {
  const _BlockchainCard({required this.feature});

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

class _HiveFeaturesSection extends StatelessWidget {
  const _HiveFeaturesSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final features = HiveServiceContent.madangFeatures;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '하이브마당의 주요 기능',
              en: 'Key capabilities of Hive Madang',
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
              ko: 'Hive 온체인 생태계를 한국어 사용자가 편하게 활용할 수 있도록 다듬었습니다.',
              en: 'Designed to make the Hive ecosystem effortless for Korean-speaking creators and readers.',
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
                for (var i = 0; i < features.length; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(child: _MadangFeatureColumn(feature: features[i])),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < features.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  _MadangFeatureColumn(feature: features[i]),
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
                  ko: 'onsai (온사이) 보기 →',
                  en: 'Explore onsai →',
                ),
                onTap: RouteManager.toOnsaiService,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MadangFeatureColumn extends StatelessWidget {
  const _MadangFeatureColumn({required this.feature});

  final ServiceFeatureCardData feature;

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
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}

class _HiveClosingSection extends StatelessWidget {
  const _HiveClosingSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return ClosingCtaSection(
      title: LocalizationService.pick(
        ko: '커뮤니티 플랫폼이나 Web3 연동 협업이 필요하신가요?',
        en: 'Interested in community platforms or Hive integrations?',
      ),
      subtitle: LocalizationService.pick(
        ko: '하이브마당 운영 경험이나 커뮤니티·블록체인 연동에 대해 편하게 문의해 주세요.',
        en: 'Reach out to discuss community platform architecture or Hive ecosystem integrations.',
      ),
    );
  }
}
