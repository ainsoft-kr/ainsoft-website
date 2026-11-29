import 'package:flutter/material.dart';

import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/services/controllers/services_view_model.dart';
import '/modules/services/data/services_content.dart';
import '/shared/design/editorial_primitives.dart';

class ServicesHeroSection extends StatelessWidget {
  const ServicesHeroSection({super.key, required this.onJumpToTechSpecs});

  final VoidCallback onJumpToTechSpecs;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return EditorialPageHero(
      eyebrow: LocalizationService.pick(ko: '맞춤 AI 구축', en: 'AI Services'),
      title: LocalizationService.pick(
        ko: '우리 현장의 문서와 영상을 읽는\n맞춤 AI를 구축합니다',
        en: 'Custom AI built for your documents, imagery, and infrastructure',
      ),
      lead: LocalizationService.pick(
        ko: '범용 데모가 아니라 고객사의 데이터와 보안 환경 안에서 실제 업무를 줄여주는 AI를 설계합니다. 짧은 PoC로 효과를 먼저 확인한 뒤 사내 운영 환경까지 단계적으로 구축합니다.',
        en: 'We design and deploy multimodal and on-premises LLM systems around your real data and security boundaries — starting with a scoped PoC before production rollout.',
      ),
      secondaryLabel: LocalizationService.pick(
        ko: '개발자 기술 정보 바로 보기 →',
        en: 'Jump to Technical Specs →',
      ),
      onSecondaryTap: onJumpToTechSpecs,
    );
  }
}

class ServicesCoreDeliverablesSection extends StatelessWidget {
  const ServicesCoreDeliverablesSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final deliverables = ServicesViewModel().coreDeliverables;

    return EditorialSectionBand(
      backgroundColor: EditorialColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '바로 구축할 수 있는 3가지 핵심 영역',
              en: 'Three core delivery areas',
            ),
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
              ko: '현장 데이터와 업무 흐름이 분명한 과제부터 빠르게 검증하고 운영에 연결합니다.',
              en: 'Focused engagements where document, vision, or private LLM capabilities deliver immediate operational value.',
            ),
            style: editorialTextStyle(
              fontSize: 17,
              color: EditorialColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isBrowser)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < deliverables.length; i++) ...[
                    if (i > 0) const SizedBox(width: 20),
                    Expanded(
                      child: _DeliverableCard(deliverable: deliverables[i]),
                    ),
                  ],
                ],
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < deliverables.length; i++) ...[
                  if (i > 0) const SizedBox(height: 20),
                  _DeliverableCard(deliverable: deliverables[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _DeliverableCard extends StatelessWidget {
  const _DeliverableCard({required this.deliverable});

  final ServiceDeliverableData deliverable;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: EditorialColors.cream,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: EditorialColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            deliverable.number,
            style: editorialProductNameStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialColors.muted,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            deliverable.title,
            style: editorialTextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: EditorialColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            deliverable.summary,
            style: editorialTextStyle(
              fontSize: 15,
              color: EditorialColors.ink2,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 20),
          const Divider(height: 1, color: EditorialColors.line),
          const SizedBox(height: 16),
          for (var i = 0; i < deliverable.useCases.length; i++) ...[
            if (i > 0) const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '—',
                  style: editorialTextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: EditorialColors.muted,
                    height: 1.55,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    deliverable.useCases[i],
                    style: editorialTextStyle(
                      fontSize: 14,
                      color: EditorialColors.ink,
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

class ServicesExtendedSection extends StatelessWidget {
  const ServicesExtendedSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final areas = ServicesViewModel().extendedAreas;

    return EditorialSectionBand(
      backgroundColor: EditorialColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '확장 상담 가능 영역',
              en: 'Extended consultation areas',
            ),
            style: editorialTextStyle(
              fontSize: editorialSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: EditorialColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Text(
              LocalizationService.pick(
                ko: '센서·제어·3D·음성 등 외부 시스템과 함께 설계해야 하는 과제도 현장 구조에 맞춰 공동 검토합니다.',
                en: 'For workloads requiring external sensors, control systems, 3D pipelines, or audio models, we scope realistic hybrid architectures together.',
              ),
              style: editorialTextStyle(
                fontSize: 17,
                color: EditorialColors.muted,
                height: isKorean ? 1.6 : 1.55,
              ),
            ),
          ),
          const SizedBox(height: 36),
          for (var i = 0; i < areas.length; i++)
            _ExtendedAreaRow(area: areas[i], isFirst: i == 0),
        ],
      ),
    );
  }
}

class _ExtendedAreaRow extends StatelessWidget {
  const _ExtendedAreaRow({required this.area, required this.isFirst});

  final ExtendedServiceAreaData area;
  final bool isFirst;

  @override
  Widget build(BuildContext context) {
    final responsive = CorporateResponsive.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 18),
      decoration: BoxDecoration(
        border: Border(
          top: isFirst
              ? const BorderSide(color: EditorialColors.ink, width: 2)
              : const BorderSide(color: EditorialColors.line),
          bottom: const BorderSide(color: EditorialColors.line),
        ),
      ),
      child: responsive.isBrowser
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  flex: 4,
                  child: Text(
                    area.title,
                    style: editorialTextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      color: EditorialColors.ink,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  flex: 7,
                  child: Text(
                    area.note,
                    style: editorialTextStyle(
                      fontSize: 15,
                      color: EditorialColors.muted,
                      height: 1.6,
                    ),
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  area.title,
                  style: editorialTextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: EditorialColors.ink,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  area.note,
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

class ServicesDeveloperSection extends StatelessWidget {
  const ServicesDeveloperSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final viewModel = ServicesViewModel();
    final stacks = viewModel.techStacks;
    final repos = viewModel.repositories;

    return EditorialSectionBand(
      backgroundColor: EditorialColors.ink,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '개발자를 위한 기술 정보',
              en: 'For Developers',
            ),
            style: editorialTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialColors.onInkMuted,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '멀티모달·온프레미스 LLM 기술 스택',
              en: 'Multimodal & On-Prem LLM Stack',
            ),
            style: editorialTextStyle(
              fontSize: editorialSectionTitleSize(responsive),
              fontWeight: FontWeight.w800,
              color: EditorialColors.onInk,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              LocalizationService.pick(
                ko: 'InternVL 기반 멀티모달 이해와 Ollama·vLLM·BitNet·llama.cpp 기반 추론 스택을 고객 인프라에 맞춰 조합합니다.',
                en: 'We combine InternVL multimodal pipelines with Ollama, vLLM, BitNet, and llama.cpp runtimes tailored to your hardware.',
              ),
              style: editorialTextStyle(
                fontSize: 17,
                color: EditorialColors.onInkMuted,
                height: isKorean ? 1.6 : 1.55,
              ),
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _StackBlock(stack: stacks[0]),
                const SizedBox(height: 20),
                _StackBlock(stack: stacks[1]),
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _StackBlock(stack: stacks[0])),
                  const SizedBox(width: 20),
                  Expanded(child: _StackBlock(stack: stacks[1])),
                ],
              ),
            ),
          const SizedBox(height: 40),
          Text(
            LocalizationService.pick(
              ko: '주요 오픈소스 런타임 저장소',
              en: 'Open Source Runtime Repositories',
            ),
            style: editorialTextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: EditorialColors.onInk,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              for (final repo in repos)
                EditorialRepoLinkButton(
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

class _StackBlock extends StatelessWidget {
  const _StackBlock({required this.stack});

  final ServiceTechStackData stack;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: EditorialColors.lineOnInk),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            stack.title,
            style: editorialTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: EditorialColors.onInk,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            stack.summary,
            style: editorialTextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: EditorialColors.onInkMuted,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < stack.points.length; i++) ...[
            if (i > 0) const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '·',
                  style: editorialTextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: EditorialColors.onInkMuted,
                    height: 1.55,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    stack.points[i],
                    style: editorialTextStyle(
                      fontSize: 14,
                      color: EditorialColors.onInkMuted,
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

class ServicesClosingCtaSection extends StatelessWidget {
  const ServicesClosingCtaSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return EditorialClosingCtaSection(
      title: LocalizationService.pick(
        ko: '현장 데이터로 작은 PoC부터 검증해 보세요',
        en: 'Validate with a focused PoC on your real data',
      ),
      subtitle: LocalizationService.pick(
        ko: '다루고 싶은 문서·이미지 유형과 사내 인프라 조건을 알려주시면 현실적인 구축 범위를 제안해 드립니다.',
        en: 'Tell us about your document or visual data and infrastructure constraints, and we will propose a realistic rollout scope.',
      ),
    );
  }
}
