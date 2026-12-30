import 'package:flutter/material.dart';

import '/modules/locale/data/services/localization_service.dart';
import '/modules/solutions/controllers/solutions_view_model.dart';
import '/modules/solutions/data/solutions_content.dart';
import '/shared/design/site_components.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';

class SolutionsHeroSection extends StatelessWidget {
  const SolutionsHeroSection({super.key, required this.onJumpToTechSpecs});

  final VoidCallback onJumpToTechSpecs;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return PageHero(
      eyebrow: LocalizationService.pick(
        ko: '엔터프라이즈 AI 에이전트 솔루션',
        en: 'Enterprise AI Agent Solution',
      ),
      title: LocalizationService.pick(
        ko: '기업이 안심하고 도입하는\n에이전트 실행·거버넌스 플랫폼',
        en: 'The governed runtime for enterprise AI agents',
      ),
      lead: LocalizationService.pick(
        ko: '에이전트가 사내 데이터에 접근하고 실제 시스템을 실행하려면 권한 통제, 사람 승인, 감사 로그가 필수입니다. AISOpsFlow와 Ainsoft RAG로 통제 가능한 온프레미스 에이전트 환경을 제공합니다.',
        en: 'Production AI agents need access controls, human approvals, and audit trails. AISOpsFlow and Ainsoft RAG provide a governed on-premises runtime for enterprise teams.',
      ),
      secondaryLabel: LocalizationService.pick(
        ko: '개발자 기술 정보 바로 보기 →',
        en: 'Jump to Technical Specs →',
      ),
      onSecondaryTap: onJumpToTechSpecs,
    );
  }
}

class SolutionsCoreEnginesSection extends StatelessWidget {
  const SolutionsCoreEnginesSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final engines = SolutionsViewModel().engines;

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '두 가지 핵심 엔진',
              en: 'Two core engines',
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
              ko: '실행 통제를 맡는 엔진과 권한 기반 지식 검색을 맡는 엔진이 역할을 분명하게 나눕니다.',
              en: 'Clear separation between governed execution and permission-aware knowledge retrieval.',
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
                _EngineCard(engine: engines[0]),
                const SizedBox(height: 20),
                _EngineCard(engine: engines[1]),
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _EngineCard(engine: engines[0])),
                  const SizedBox(width: 20),
                  Expanded(child: _EngineCard(engine: engines[1])),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _EngineCard extends StatelessWidget {
  const _EngineCard({required this.engine});

  final SolutionEngineData engine;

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
            engine.role,
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            engine.name,
            style: siteBrandTextStyle(
              fontSize: 26,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            engine.summary,
            style: siteTextStyle(
              fontSize: 16,
              color: SiteColors.ink2,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 24),
          const Divider(height: 1, color: SiteColors.line),
          const SizedBox(height: 20),
          for (var i = 0; i < engine.highlights.length; i++) ...[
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
                    engine.highlights[i],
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

class SolutionsAdoptionAndScenariosSection extends StatelessWidget {
  const SolutionsAdoptionAndScenariosSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final viewModel = SolutionsViewModel();
    final modes = viewModel.adoptionModes;
    final scenarios = viewModel.scenarios;

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '조직 상황에 맞는 3가지 도입 방식',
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
              ko: '전체 스택을 한 번에 바꾸지 않고, 지금 가장 필요한 거버넌스 레이어부터 붙일 수 있습니다.',
              en: 'Adopt the full runtime or start with the governance layer your team needs most today.',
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
          const SizedBox(height: 64),
          Text(
            LocalizationService.pick(
              ko: '현장 적용 장면',
              en: 'Enterprise agent scenarios',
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
              ko: '권한 통제와 승인 거버넌스가 들어갈 때 달라지는 실제 운영 흐름입니다.',
              en: 'Before and after adding permission-aware search and human-approved execution.',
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
                for (var i = 0; i < scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(width: 24),
                  Expanded(
                    child: ScenarioCard(
                      who: scenarios[i].who,
                      category: scenarios[i].category,
                      title: scenarios[i].title,
                      before: scenarios[i].before,
                      after: scenarios[i].after,
                    ),
                  ),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  ScenarioCard(
                    who: scenarios[i].who,
                    category: scenarios[i].category,
                    title: scenarios[i].title,
                    before: scenarios[i].before,
                    after: scenarios[i].after,
                  ),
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

  final SolutionAdoptionModeData mode;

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

class SolutionsDeveloperSection extends StatelessWidget {
  const SolutionsDeveloperSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final viewModel = SolutionsViewModel();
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

  final SolutionTechSpecData spec;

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

class SolutionsClosingCtaSection extends StatelessWidget {
  const SolutionsClosingCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return ClosingCtaSection(
      title: LocalizationService.pick(
        ko: '우리 환경에 맞는 에이전트 거버넌스 구조를 함께 검토해 보세요',
        en: 'Review the right agent governance setup for your environment',
      ),
      subtitle: LocalizationService.pick(
        ko: '현재 운영 채널과 사내 문서·권한 구조를 알려주시면 PoC 범위와 배포 구조를 정리해 드립니다.',
        en: 'Share your ops channels and document permission setup, and we will outline a practical PoC and deployment plan.',
      ),
    );
  }
}
