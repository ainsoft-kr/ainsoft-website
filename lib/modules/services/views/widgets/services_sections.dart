import 'package:flutter/material.dart';

import '/core/infrastructure/links/external_link_opener.dart';
import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/services/controllers/services_view_model.dart';
import '/modules/services/data/services_content.dart';
import '/shared/design/site_components.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';

class ServicesHeroSection extends StatelessWidget {
  const ServicesHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return PageHero(
      eyebrow: LocalizationService.pick(ko: '서비스', en: 'Services'),
      title: LocalizationService.pick(
        ko: 'AINSOFT가 직접 만들고\n운영하는 서비스',
        en: 'Platforms built and operated by AINSOFT',
      ),
      lead: LocalizationService.pick(
        ko: '사람과 AI가 안전하게 공존하는 E2EE 메신저 온사이(onsai)와 Hive 생태계 기반 한국어 커뮤니티 하이브마당을 직접 설계하고 운영합니다.',
        en: 'We build and operate live platforms including onsai, an E2EE messenger where humans and AI personas coexist, and Hive Madang, a Korean social community.',
      ),
      showContactCta: true,
    );
  }
}

class ServicesLineupSection extends StatelessWidget {
  const ServicesLineupSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final services = ServicesViewModel().services;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '운영 중인 두 가지 플랫폼',
              en: 'Two live platforms',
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
              ko: '프라이버시 중심 AI 메신저와 개방형 웹 커뮤니티를 실제 서비스로 운영하고 있습니다.',
              en: 'Privacy-first AI messaging and an open web community running in production.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < services.length; i++) ...[
                  if (i > 0) const SizedBox(height: 20),
                  _LiveServiceCard(service: services[i], equalHeight: false),
                ],
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < services.length; i++) ...[
                    if (i > 0) const SizedBox(width: 20),
                    Expanded(
                      child: _LiveServiceCard(
                        service: services[i],
                        equalHeight: true,
                      ),
                    ),
                  ],
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _LiveServiceCard extends StatelessWidget {
  const _LiveServiceCard({
    required this.service,
    required this.equalHeight,
  });

  final LiveServiceItemData service;
  final bool equalHeight;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    return Container(
      padding: const EdgeInsets.all(28),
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
                  service.screenshotAssetPath,
                  fit: BoxFit.cover,
                  alignment: Alignment.topCenter,
                ),
              ),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            service.category,
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            service.name,
            style: siteTextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            service.summary,
            style: siteTextStyle(
              fontSize: 16,
              color: SiteColors.ink2,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, color: SiteColors.line),
          const SizedBox(height: 20),
          for (var i = 0; i < service.highlights.length; i++) ...[
            if (i > 0) const SizedBox(height: 12),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '—',
                  style: siteTextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: SiteColors.muted,
                    height: 1.55,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    service.highlights[i],
                    style: siteTextStyle(
                      fontSize: 15,
                      color: SiteColors.ink,
                      height: 1.55,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 24),
          if (equalHeight) const Spacer(),
          Wrap(
            spacing: 20,
            runSpacing: 12,
            children: [
              TextLinkArrow(
                label: service.detailLabel,
                onTap: () => RouteManager.offAll(service.detailRoute),
              ),
              TextLinkArrow(
                label: service.actionLabel,
                onTap: () => openExternalUrl(service.url),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ServicesPrinciplesSection extends StatelessWidget {
  const ServicesPrinciplesSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final principles = ServicesViewModel().principles;

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '서비스를 운영하는 원칙',
              en: 'Principles behind our platforms',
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
              ko: '사용자의 신뢰와 개방형 연결성을 중심으로 서비스를 발전시킵니다.',
              en: 'Built around user trust, explicit AI boundaries, and open integration.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isBrowser)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < principles.length; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(child: _PrincipleColumn(principle: principles[i])),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < principles.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  _PrincipleColumn(principle: principles[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _PrincipleColumn extends StatelessWidget {
  const _PrincipleColumn({required this.principle});

  final ServicePrincipleData principle;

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
            principle.number,
            style: siteBrandTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            principle.title,
            style: siteTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            principle.description,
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

class ServicesClosingCtaSection extends StatelessWidget {
  const ServicesClosingCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return ClosingCtaSection(
      title: LocalizationService.pick(
        ko: '서비스 제휴나 연동이 필요하신가요?',
        en: 'Interested in partnering or integrating with our platforms?',
      ),
      subtitle: LocalizationService.pick(
        ko: '온사이 AI 페르소나 연동이나 플랫폼 협업에 대해 편하게 문의해 주세요.',
        en: 'Reach out to discuss onsai AI integrations, custom deployments, or platform partnerships.',
      ),
    );
  }
}
