import 'package:flutter/material.dart';

import '/shared/modules/app_shell/app_shell_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/products/controllers/products_view_model.dart';
import '/modules/products/data/products_content.dart';
import '/shared/design/site_components.dart';

class ProductsHeroSection extends StatelessWidget {
  const ProductsHeroSection({super.key, required this.onJumpToTechSpecs});

  final VoidCallback onJumpToTechSpecs;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return PageHero(
      eyebrow: LocalizationService.pick(ko: '자체 제품', en: 'Products'),
      title: LocalizationService.pick(
        ko: '운영 자동화와 지식검색을\n바로 도입하는 제품',
        en: 'Ready-to-deploy products for ops automation and knowledge search',
      ),
      lead: LocalizationService.pick(
        ko: '반복되는 대응 절차는 AISOpsFlow가 실행하고, 판단에 필요한 매뉴얼과 과거 이력은 Ainsoft RAG가 찾아줍니다. 함께 쓸 수도, 필요한 제품부터 하나씩 도입할 수도 있습니다.',
        en: 'AISOpsFlow automates approved operational workflows while Ainsoft RAG surfaces manuals, policies, and incident history inside your existing tools.',
      ),
      secondaryLabel: LocalizationService.pick(
        ko: '개발자 기술 정보 바로 보기 →',
        en: 'Jump to Technical Specs →',
      ),
      onSecondaryTap: onJumpToTechSpecs,
    );
  }
}

class ProductsLineupSection extends StatelessWidget {
  const ProductsLineupSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final viewModel = ProductsViewModel();
    final products = viewModel.products;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '두 가지 핵심 제품',
              en: 'Two core products',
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
              ko: '실행을 맡는 제품과 검색을 맡는 제품이 역할을 분명하게 나눕니다.',
              en: 'Clear separation between workflow execution and embedded knowledge retrieval.',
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
                _ProductCard(product: products[0]),
                const SizedBox(height: 20),
                _ProductCard(product: products[1]),
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _ProductCard(product: products[0])),
                  const SizedBox(width: 20),
                  Expanded(child: _ProductCard(product: products[1])),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({required this.product});

  final ProductItemData product;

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
          Text(
            product.role,
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            product.name,
            style: siteBrandTextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            product.summary,
            style: siteTextStyle(
              fontSize: 16,
              color: SiteColors.ink2,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, color: SiteColors.line),
          const SizedBox(height: 20),
          for (var i = 0; i < product.highlights.length; i++) ...[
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
                    product.highlights[i],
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
        ],
      ),
    );
  }
}

class ProductsAdoptionSection extends StatelessWidget {
  const ProductsAdoptionSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final modes = ProductsViewModel().adoptionModes;

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '팀 상황에 맞는 3가지 도입 방식',
              en: 'Three ways to adopt',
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
              ko: '전체를 한 번에 바꿀 필요 없이 가장 급한 지점부터 시작합니다.',
              en: 'Start with the workflow or search problem that matters most today.',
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
                for (var i = 0; i < modes.length; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(child: _AdoptionModeColumn(mode: modes[i])),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < modes.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  _AdoptionModeColumn(mode: modes[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _AdoptionModeColumn extends StatelessWidget {
  const _AdoptionModeColumn({required this.mode});

  final ProductAdoptionModeData mode;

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
            mode.number,
            style: siteBrandTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            mode.title,
            style: siteTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            mode.description,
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

class ProductsDeveloperSection extends StatelessWidget {
  const ProductsDeveloperSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final viewModel = ProductsViewModel();
    final specs = viewModel.techSpecs;
    final repos = viewModel.repositories;

    return PageSection(
      backgroundColor: SiteColors.ink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '개발자를 위한 기술 정보',
              en: 'For Developers',
            ),
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInkMuted,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '아키텍처와 오픈소스 저장소',
              en: 'Architecture & Open Source Repositories',
            ),
            style: siteTextStyle(
              fontSize: siteSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: SiteColors.onInk,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              LocalizationService.pick(
                ko: '배포 경계, 확장 계약, 그리고 바로 연동해 볼 수 있는 공개 GitHub 저장소를 정리했습니다.',
                en: 'Deployment boundaries, integration contracts, and public GitHub repositories ready for evaluation.',
              ),
              style: siteTextStyle(
                fontSize: 17,
                color: SiteColors.onInkMuted,
                height: isKorean ? 1.6 : 1.55,
              ),
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _TechSpecBlock(spec: specs[0]),
                const SizedBox(height: 20),
                _TechSpecBlock(spec: specs[1]),
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _TechSpecBlock(spec: specs[0])),
                  const SizedBox(width: 20),
                  Expanded(child: _TechSpecBlock(spec: specs[1])),
                ],
              ),
            ),
          const SizedBox(height: 40),
          Text(
            LocalizationService.pick(
              ko: 'GitHub 저장소',
              en: 'GitHub Repositories',
            ),
            style: siteTextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInk,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final repo in repos)
                RepoLinkButton(
                  label: repo.label,
                  subtitle: repo.subtitle,
                  url: repo.url,
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TechSpecBlock extends StatelessWidget {
  const _TechSpecBlock({required this.spec});

  final ProductTechSpecData spec;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: SiteColors.lineOnInk),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            spec.productName,
            style: siteBrandTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInk,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            spec.architectureSummary,
            style: siteTextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: SiteColors.onInkMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < spec.details.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '·',
                  style: siteTextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: SiteColors.onInkMuted,
                    height: 1.55,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    spec.details[i],
                    style: siteTextStyle(
                      fontSize: 14,
                      color: SiteColors.onInkMuted,
                      height: 1.55,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class ProductsClosingCtaSection extends StatelessWidget {
  const ProductsClosingCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return ClosingCtaSection(
      title: LocalizationService.pick(
        ko: '우리 환경에 맞는 제품 구성을 함께 검토해 보세요',
        en: 'Review the right product setup for your environment',
      ),
      subtitle: LocalizationService.pick(
        ko: '현재 운영 채널과 문서 환경을 알려주시면 PoC 범위와 배포 구조를 정리해 드립니다.',
        en: 'Share your ops channels and document setup, and we will outline a practical PoC and deployment plan.',
      ),
    );
  }
}
