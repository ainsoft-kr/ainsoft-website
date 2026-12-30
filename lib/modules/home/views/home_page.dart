import 'package:flutter/material.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/site_components.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey _flowSectionKey = GlobalKey();

  void _scrollToFlow() {
    final targetContext = _flowSectionKey.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Column(
      children: [
        _HomeHeroSection(onSeeHowItWorks: _scrollToFlow),
        const _HomeOfferingsSection(),
        _HomeFlowSection(key: _flowSectionKey),
        const _HomeScenariosSection(),
        const _HomeAssuranceSection(),
        ClosingCtaSection(
          title: LocalizationService.pick(
            ko: '우리 조직의 첫 에이전트 워크플로우부터 함께 설계해 보세요',
            en: 'Design your first governed agent workflow with us',
          ),
          subtitle: LocalizationService.pick(
            ko: '현재 운영 흐름이나 사내 문서·권한 구조를 들려주시면, 에이전트 거버넌스가 들어갈 지점을 같이 찾아드립니다.',
            en: 'Share your current ops flow and permission boundaries, and we will identify where governed AI agents fit best.',
          ),
        ),
      ],
    );
  }
}

class _HomeHeroSection extends StatelessWidget {
  const _HomeHeroSection({required this.onSeeHowItWorks});

  final VoidCallback onSeeHowItWorks;

  @override
  Widget build(BuildContext context) {
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final heroSize = responsive.isMobile
        ? 34.0
        : responsive.isTablet
        ? 46.0
        : 58.0;
    final leadSize = responsive.isMobile ? 17.0 : 20.0;

    return PageSection(
      backgroundColor: SiteColors.ink,
      isHero: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '엔터프라이즈 에이전트 솔루션 · 자체 운영 서비스',
              en: 'Enterprise Agent Solutions · Live Platforms',
            ),
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInkMuted,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            LocalizationService.pick(
              ko: '통제 가능한 AI 에이전트,\n직접 운영하는 서비스.',
              en: 'Governed AI agents and live platforms built for real work.',
            ),
            style: siteTextStyle(
              fontSize: heroSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.onInk,
              height: isKorean ? 1.18 : 1.12,
              letterSpacing: -0.02 * heroSize,
            ),
          ),
          const SizedBox(height: 24),
          Text(
            LocalizationService.pick(
              ko: 'AINSOFT는 기업용 에이전트 실행·거버넌스 솔루션(AISOpsFlow · Ainsoft RAG)을 제공하고, 온사이·하이브마당 같은 자체 서비스를 직접 운영합니다.',
              en: 'AINSOFT delivers an enterprise AI agent execution and governance platform (AISOpsFlow · Ainsoft RAG) alongside live services including onsai and Hive Madang.',
            ),
            style: siteTextStyle(
              fontSize: leadSize,
              fontWeight: FontWeight.w400,
              color: SiteColors.onInkMuted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 36),
          Wrap(
            spacing: 20,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              PrimaryCtaButton(
                label: LocalizationService.pick(ko: '도입 문의', en: 'Contact'),
                onPressed: RouteManager.toContact,
              ),
              TextLinkArrow(
                label: LocalizationService.pick(
                  ko: '어떻게 동작하나요 →',
                  en: 'See how it works →',
                ),
                onTap: onSeeHowItWorks,
                color: SiteColors.onInk,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeOfferingsSection extends StatelessWidget {
  const _HomeOfferingsSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = siteSectionTitleSize(responsive);

    final solutionCard = _OfferCard(
      equalHeight: !responsive.isMobile,
      kind: LocalizationService.pick(ko: '솔루션', en: 'Solutions'),
      title: LocalizationService.pick(
        ko: '엔터프라이즈 에이전트 실행·거버넌스',
        en: 'Enterprise Agent Execution & Governance',
      ),
      description: LocalizationService.pick(
        ko: '에이전트가 안전하게 데이터를 찾고 승인된 작업만 실행하도록 통제하는 온프레미스 플랫폼입니다.',
        en: 'An on-premises runtime that governs how AI agents retrieve authorized data and execute approved actions.',
      ),
      items: [
        _OfferSubItem(
          title: 'AISOpsFlow',
          useProductFont: true,
          subtitle: LocalizationService.pick(
            ko: '감지 → 승인 → 실행 → 보고 거버넌스',
            en: 'Detect → Approve → Execute → Report governance',
          ),
        ),
        _OfferSubItem(
          title: 'Ainsoft RAG',
          useProductFont: true,
          subtitle: LocalizationService.pick(
            ko: '권한 인식 내장형 지식 검색',
            en: 'Permission-aware embedded retrieval',
          ),
        ),
      ],
      supplement: LocalizationService.pick(
        ko: '통합 플랫폼으로 도입하거나 필요한 엔진부터 시작할 수 있습니다.',
        en: 'Adopt both together or start with either governance layer.',
      ),
      linkLabel: LocalizationService.pick(
        ko: '솔루션 자세히 보기 →',
        en: 'Explore Solutions →',
      ),
      onTapLink: RouteManager.toSolutions,
    );

    final serviceCard = _OfferCard(
      equalHeight: !responsive.isMobile,
      kind: LocalizationService.pick(ko: '서비스', en: 'Services'),
      title: LocalizationService.pick(
        ko: '직접 만들고 운영하는 서비스',
        en: 'Platforms Built & Operated by AINSOFT',
      ),
      description: LocalizationService.pick(
        ko: '프라이버시 중심의 AI 메신저와 개방형 웹 커뮤니티 플랫폼을 직접 운영합니다.',
        en: 'We operate privacy-first AI messaging and open web community platforms in production.',
      ),
      items: [
        _OfferSubItem(
          title: 'onsai',
          useProductFont: true,
          subtitle: LocalizationService.pick(
            ko: 'E2EE 보안 메신저 · AI 페르소나 플랫폼',
            en: 'E2EE messenger & AI persona platform',
          ),
        ),
        _OfferSubItem(
          title: LocalizationService.pick(
            ko: '하이브마당',
            en: 'Hive Madang',
          ),
          useProductFont: false,
          subtitle: LocalizationService.pick(
            ko: 'Hive 기반 한국어 커뮤니티 · 블로그 · 스레드',
            en: 'Korean Hive community, blogs & threads',
          ),
        ),
      ],
      supplement: LocalizationService.pick(
        ko: '실서비스 운영 경험이 엔터프라이즈 솔루션의 안정성으로 이어집니다.',
        en: 'Live platform operations directly inform the reliability of our enterprise stack.',
      ),
      linkLabel: LocalizationService.pick(
        ko: '서비스 자세히 보기 →',
        en: 'Explore Services →',
      ),
      onTapLink: RouteManager.toServices,
    );

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: 'AINSOFT가 하는 두 가지',
              en: 'Two pillars of AINSOFT',
            ),
            style: siteTextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '기업용 AI 에이전트 거버넌스 솔루션과, 직접 운영하는 플랫폼 서비스.',
              en: 'Enterprise AI agent governance solutions and live platforms we operate ourselves.',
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
                solutionCard,
                const SizedBox(height: 20),
                serviceCard,
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: solutionCard),
                  const SizedBox(width: 20),
                  Expanded(child: serviceCard),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _OfferSubItem {
  const _OfferSubItem({
    required this.title,
    required this.subtitle,
    required this.useProductFont,
  });

  final String title;
  final String subtitle;
  final bool useProductFont;
}

class _OfferCard extends StatelessWidget {
  const _OfferCard({
    required this.equalHeight,
    required this.kind,
    required this.title,
    required this.description,
    required this.items,
    required this.supplement,
    required this.linkLabel,
    required this.onTapLink,
  });

  final bool equalHeight;
  final String kind;
  final String title;
  final String description;
  final List<_OfferSubItem> items;
  final String supplement;
  final String linkLabel;
  final VoidCallback onTapLink;

  @override
  Widget build(BuildContext context) {
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: SiteColors.ink,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kind,
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInkMuted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: siteTextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInk,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: siteTextStyle(
              fontSize: 16,
              color: SiteColors.onInkMuted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 20),
          if (responsive.isBrowser)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _OfferSubItemBox(item: items[0])),
                  const SizedBox(width: 12),
                  Expanded(child: _OfferSubItemBox(item: items[1])),
                ],
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _OfferSubItemBox(item: items[0]),
                const SizedBox(height: 12),
                _OfferSubItemBox(item: items[1]),
              ],
            ),
          const SizedBox(height: 20),
          Text(
            supplement,
            style: siteTextStyle(
              fontSize: 14,
              color: SiteColors.onInkMuted,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 20),
          if (equalHeight) const Spacer(),
          TextLinkArrow(
            label: linkLabel,
            onTap: onTapLink,
            color: SiteColors.onInk,
          ),
        ],
      ),
    );
  }
}

class _OfferSubItemBox extends StatelessWidget {
  const _OfferSubItemBox({required this.item});

  final _OfferSubItem item;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: item.useProductFont
                ? siteBrandTextStyle(fontSize: 18, color: SiteColors.onInk)
                : siteTextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: SiteColors.onInk,
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            item.subtitle,
            style: siteTextStyle(
              fontSize: 14,
              color: SiteColors.onInkMuted,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _FlowStepData {
  const _FlowStepData({
    required this.number,
    required this.title,
    required this.description,
    required this.owner,
    this.isHuman = false,
  });

  final String number;
  final String title;
  final String description;
  final String owner;
  final bool isHuman;
}

class _HomeFlowSection extends StatelessWidget {
  const _HomeFlowSection({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = siteSectionTitleSize(responsive);

    final steps = [
      _FlowStepData(
        number: '01',
        title: LocalizationService.pick(ko: '감지', en: 'Detect'),
        description: LocalizationService.pick(
          ko: '장애·티켓·이벤트 알림 수신',
          en: 'Receive alert, ticket, or event triggers',
        ),
        owner: 'AISOpsFlow',
      ),
      _FlowStepData(
        number: '02',
        title: LocalizationService.pick(ko: '근거 찾기', en: 'Retrieve'),
        description: LocalizationService.pick(
          ko: '관련 매뉴얼과 과거 처리 이력 자동 검색',
          en: 'Search relevant runbooks and past incidents',
        ),
        owner: 'Ainsoft RAG',
      ),
      _FlowStepData(
        number: '03',
        title: LocalizationService.pick(ko: '승인', en: 'Approve'),
        description: LocalizationService.pick(
          ko: '담당자는 확인하고 승인만',
          en: 'Operator reviews context and approves',
        ),
        owner: LocalizationService.pick(ko: '사람', en: 'Human'),
        isHuman: true,
      ),
      _FlowStepData(
        number: '04',
        title: LocalizationService.pick(ko: '실행', en: 'Execute'),
        description: LocalizationService.pick(
          ko: '정해진 대응 절차를 자동 실행',
          en: 'Run the approved remediation workflow',
        ),
        owner: 'AISOpsFlow',
      ),
      _FlowStepData(
        number: '05',
        title: LocalizationService.pick(ko: '보고', en: 'Report'),
        description: LocalizationService.pick(
          ko: '처리 결과를 채널로 자동 공유',
          en: 'Share execution results back to your channel',
        ),
        owner: 'AISOpsFlow',
      ),
    ];

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '에이전트가 준비하고, 사람은 승인만 합니다',
              en: 'Agents do the legwork; humans stay in control',
            ),
            style: siteTextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '운영팀은 반복 작업 대신 승인과 판단에만 집중합니다.',
              en: 'Your ops team focuses on judgment and approval instead of repetitive handoffs.',
            ),
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isBrowser)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < steps.length; i++)
                    Expanded(
                      child: _FlowStepCard(
                        step: steps[i],
                        index: i,
                        total: steps.length,
                        connected: true,
                      ),
                    ),
                ],
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < steps.length; i++) ...[
                  if (i > 0) const SizedBox(height: 12),
                  _FlowStepCard(
                    step: steps[i],
                    index: i,
                    total: steps.length,
                    connected: false,
                  ),
                ],
              ],
            ),
          const SizedBox(height: 24),
          TextLinkArrow(
            label: LocalizationService.pick(
              ko: '개발자를 위한 아키텍처 보기 →',
              en: 'Explore Solution Architecture →',
            ),
            onTap: RouteManager.toSolutions,
          ),
        ],
      ),
    );
  }
}

class _FlowStepCard extends StatelessWidget {
  const _FlowStepCard({
    required this.step,
    required this.index,
    required this.total,
    required this.connected,
  });

  final _FlowStepData step;
  final int index;
  final int total;
  final bool connected;

  @override
  Widget build(BuildContext context) {
    final isFirst = index == 0;
    final isLast = index == total - 1;
    final borderRadius = connected
        ? BorderRadius.horizontal(
            left: isFirst ? const Radius.circular(14) : Radius.zero,
            right: isLast ? const Radius.circular(14) : Radius.zero,
          )
        : BorderRadius.circular(14);

    final borderSide = BorderSide(
      color: step.isHuman ? SiteColors.ink : SiteColors.line,
    );
    final border = connected
        ? Border(
            top: borderSide,
            bottom: borderSide,
            left: borderSide,
            right: isLast ? borderSide : BorderSide.none,
          )
        : Border.fromBorderSide(borderSide);

    return Semantics(
      excludeSemantics: true,
      label: LocalizationService.pick(
        ko: '$total단계 중 ${index + 1}단계: ${step.title}, ${step.description}, 담당 ${step.owner}',
        en: 'Step ${index + 1} of $total: ${step.title}, ${step.description}, handled by ${step.owner}',
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 20),
        decoration: BoxDecoration(
          color: step.isHuman ? SiteColors.ink : SiteColors.surface,
          borderRadius: borderRadius,
          border: border,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              step.number,
              style: siteBrandTextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: step.isHuman ? SiteColors.onInkMuted : SiteColors.muted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              step.title,
              style: siteTextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: step.isHuman ? SiteColors.onInk : SiteColors.ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              step.description,
              style: siteTextStyle(
                fontSize: 14,
                color: step.isHuman ? SiteColors.onInkMuted : SiteColors.muted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: step.isHuman
                    ? Colors.white.withValues(alpha: 0.14)
                    : SiteColors.sand,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                step.owner,
                style: siteTextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: step.isHuman ? SiteColors.onInk : SiteColors.ink2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HomeScenariosSection extends StatelessWidget {
  const _HomeScenariosSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = siteSectionTitleSize(responsive);

    final scenarios = [
      ScenarioCard(
        who: LocalizationService.pick(
          ko: 'IT 운영 · 관제',
          en: 'IT Ops & Monitoring',
        ),
        category: 'AISOpsFlow + Ainsoft RAG',
        title: LocalizationService.pick(
          ko: '새벽 장애 에이전트 대응',
          en: '3 AM Incident Agent',
        ),
        before: LocalizationService.pick(
          ko: '당직자가 매뉴얼을 찾고, 담당자에게 전화하고, 직접 조치',
          en: 'On-call engineers dig through manuals, call owners, and run fixes manually.',
        ),
        after: LocalizationService.pick(
          ko: '에이전트가 근거와 조치안을 준비하고, 승인 한 번으로 실행·보고',
          en: 'The agent prepares context and a remediation plan — one approval executes and reports.',
        ),
      ),
      ScenarioCard(
        who: LocalizationService.pick(
          ko: '사내 서비스데스크',
          en: 'Internal Service Desk',
        ),
        category: 'Ainsoft RAG',
        title: LocalizationService.pick(
          ko: '권한 기반 사내 정책·매뉴얼 응답',
          en: 'Permission-Scoped Policy Q&A',
        ),
        before: LocalizationService.pick(
          ko: '권한 분리 때문에 사내 문서를 AI에 연결하지 못해 반복 문의가 누적',
          en: 'Permission boundaries keep internal docs out of bots, leaving repetitive tickets to pile up.',
        ),
        after: LocalizationService.pick(
          ko: '요청자 권한에 맞는 문서만 근거로 답하고 승인 요청만 담당 팀으로 전달',
          en: 'Retrieval honors existing ACLs with verifiable citations and escalates only real approvals.',
        ),
      ),
      ScenarioCard(
        who: LocalizationService.pick(
          ko: '규제 산업 · 온프레미스',
          en: 'Regulated On-Premises',
        ),
        category: LocalizationService.pick(
          ko: '통합 거버넌스',
          en: 'Unified Governance',
        ),
        title: LocalizationService.pick(
          ko: '데이터를 밖으로 못 내보내는 환경',
          en: 'Air-Gapped & Restricted Data',
        ),
        before: LocalizationService.pick(
          ko: '보안 정책과 감사 요건 때문에 클라우드 에이전트 도입을 미룸',
          en: 'Strict data residency and audit rules stall cloud agent adoption indefinitely.',
        ),
        after: LocalizationService.pick(
          ko: '실행과 검색 모두 사내망에서 동작하고 승인·실행 감사 로그를 자동 기록',
          en: 'Execution and search stay inside your network with complete approval and action audit logs.',
        ),
      ),
    ];

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '이런 팀에서 달라집니다',
              en: 'How daily operations change',
            ),
            style: siteTextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '도입 전과 후, 운영팀의 하루가 어떻게 바뀌는지.',
              en: 'Before and after adopting AINSOFT across real team workflows.',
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
                  Expanded(child: scenarios[i]),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  scenarios[i],
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _HomeAssuranceSection extends StatelessWidget {
  const _HomeAssuranceSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final titleSize = siteSectionTitleSize(responsive);

    final items = <({String title, String body})>[
      (
        title: LocalizationService.pick(
          ko: '사내 데이터 유지',
          en: 'Data stays on-premises',
        ),
        body: LocalizationService.pick(
          ko: '실행 엔진과 문서 검색이 고객 환경 안에서 동작하며, 기존 접근 권한을 그대로 따릅니다.',
          en: 'Execution and knowledge search run inside your network while honoring existing access controls.',
        ),
      ),
      (
        title: LocalizationService.pick(
          ko: '기존 시스템 연동',
          en: 'Works with your tools',
        ),
        body: LocalizationService.pick(
          ko: 'Slack, 이메일, 사내 메신저와 기존 운영 시스템을 바꾸지 않고 그대로 연결합니다.',
          en: 'Connects directly to Slack, email, and internal systems without replacing your current stack.',
        ),
      ),
      (
        title: LocalizationService.pick(
          ko: '단계적 도입',
          en: 'Adopt step by step',
        ),
        body: LocalizationService.pick(
          ko: '반복 업무 하나나 짧은 PoC부터 시작해 검증된 흐름만 안전하게 확장합니다.',
          en: 'Start with one recurring workflow or scoped PoC, then expand only what proves value.',
        ),
      ),
    ];

    return PageSection(
      backgroundColor: SiteColors.cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '도입이 부담스럽지 않도록',
              en: 'Built for low-friction adoption',
            ),
            style: siteTextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 36),
          if (responsive.isBrowser)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(width: 28),
                  Expanded(
                    child: _AssuranceItem(
                      title: items[i].title,
                      body: items[i].body,
                    ),
                  ),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  if (i > 0) const SizedBox(height: 24),
                  _AssuranceItem(title: items[i].title, body: items[i].body),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _AssuranceItem extends StatelessWidget {
  const _AssuranceItem({required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: siteTextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: SiteColors.ink,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          body,
          style: siteTextStyle(
            fontSize: 15,
            color: SiteColors.muted,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}
