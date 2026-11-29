import 'package:flutter/material.dart';

import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/solutions/controllers/solutions_view_model.dart';
import '/modules/solutions/data/solutions_content.dart';
import '/shared/design/editorial_primitives.dart';

class SolutionsHeroSection extends StatelessWidget {
  const SolutionsHeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return EditorialPageHero(
      eyebrow: LocalizationService.pick(ko: '적용 사례', en: 'Use Cases'),
      title: LocalizationService.pick(
        ko: '도입 전과 후,\n현장의 하루가 달라집니다',
        en: 'Before and after across real operational teams',
      ),
      lead: LocalizationService.pick(
        ko: 'IT 운영센터, 서비스데스크, 규제 산업부터 제조·안전관제 현장까지. AINSOFT 제품과 맞춤 AI 구축이 실제로 바꾸는 6가지 업무 장면입니다.',
        en: 'From IT operations and service desks to regulated enterprises and factory floors — six concrete workflows showing what changes with AINSOFT.',
      ),
    );
  }
}

class SolutionsScenariosSection extends StatelessWidget {
  const SolutionsScenariosSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final scenarios = SolutionsViewModel().scenarios;

    return EditorialSectionBand(
      backgroundColor: EditorialColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '조직·상황별 6가지 적용 장면',
              en: 'Six operational scenarios',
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
              ko: '제품 적용 4가지와 현장 맞춤 AI 구축 2가지를 도입 전·후로 정리했습니다.',
              en: 'Four product deployments and two custom AI engagements compared before and after.',
            ),
            style: editorialTextStyle(
              fontSize: 17,
              color: EditorialColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 44),
          if (responsive.isBrowser || responsive.isTablet)
            _ScenarioGrid(
              scenarios: scenarios,
              columns: responsive.isBrowser ? 3 : 2,
              rowSpacing: responsive.isBrowser ? 40 : 36,
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(height: 32),
                  EditorialScenarioCard(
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

class _ScenarioGrid extends StatelessWidget {
  const _ScenarioGrid({
    required this.scenarios,
    required this.columns,
    required this.rowSpacing,
  });

  final List<SolutionScenarioData> scenarios;
  final int columns;
  final double rowSpacing;

  @override
  Widget build(BuildContext context) {
    final rows = <List<SolutionScenarioData>>[];
    for (var i = 0; i < scenarios.length; i += columns) {
      final end = (i + columns).clamp(0, scenarios.length);
      rows.add(scenarios.sublist(i, end));
    }

    return Column(
      children: [
        for (var r = 0; r < rows.length; r++) ...[
          if (r > 0) SizedBox(height: rowSpacing),
          _ScenarioRow(items: rows[r], columns: columns),
        ],
      ],
    );
  }
}

class _ScenarioRow extends StatelessWidget {
  const _ScenarioRow({required this.items, required this.columns});

  final List<SolutionScenarioData> items;
  final int columns;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < columns; i++) ...[
          if (i > 0) const SizedBox(width: 24),
          Expanded(
            child: i < items.length
                ? EditorialScenarioCard(
                    who: items[i].who,
                    category: items[i].category,
                    title: items[i].title,
                    before: items[i].before,
                    after: items[i].after,
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ],
    );
  }
}

class SolutionsRoleChangesSection extends StatelessWidget {
  const SolutionsRoleChangesSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final roles = SolutionsViewModel().roleChanges;

    return EditorialSectionBand(
      backgroundColor: EditorialColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '담당자별로 달라지는 일',
              en: 'What changes by role',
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
              ko: '실무자, 지원팀, 보안 담당자 각자의 하루에서 반복과 불안이 줄어듭니다.',
              en: 'Less manual overhead and clearer accountability for every stakeholder.',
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
                  for (var i = 0; i < roles.length; i++) ...[
                    if (i > 0) const SizedBox(width: 20),
                    Expanded(child: _RoleChangeCard(role: roles[i])),
                  ],
                ],
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < roles.length; i++) ...[
                  if (i > 0) const SizedBox(height: 20),
                  _RoleChangeCard(role: roles[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _RoleChangeCard extends StatelessWidget {
  const _RoleChangeCard({required this.role});

  final RoleChangeData role;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: EditorialColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: EditorialColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            role.role,
            style: editorialTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialColors.muted,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            role.headline,
            style: editorialTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: EditorialColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            role.detail,
            style: editorialTextStyle(
              fontSize: 15,
              color: EditorialColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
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
    return EditorialClosingCtaSection(
      title: LocalizationService.pick(
        ko: '우리 팀과 가장 닮은 장면부터 시작해 보세요',
        en: 'Start with the scenario closest to your team',
      ),
      subtitle: LocalizationService.pick(
        ko: '현재 겪고 있는 반복 업무나 현장 과제를 알려주시면 적용 가능한 흐름을 함께 설계합니다.',
        en: 'Share your recurring bottlenecks and we will map a practical before-and-after workflow together.',
      ),
    );
  }
}
