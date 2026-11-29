import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';
import '../widgets/corporate_responsive.dart';

const _ink = Color(0xFF0F2A2B);
const _ink2 = Color(0xFF224142);
const _muted = Color(0xFF536D6D);
const _cream = Color(0xFFF7F2EA);
const _sand = Color(0xFFEFE6D8);
const _surface = Color(0xFFFFFFFF);
const _accent = Color(0xFFC86E42);
const _onInk = Color(0xFFF7F2EA);
const _onInkMuted = Color(0xFFBFD0C8);
const _line = Color(0x1A0F2A2B);

TextStyle _textStyle({
  required double fontSize,
  FontWeight fontWeight = FontWeight.w400,
  Color color = _ink,
  double? height,
  double? letterSpacing,
}) {
  if (LocalizationService.isKorean) {
    return TextStyle(
      fontFamily: 'Noto Sans KR',
      fontFamilyFallback: appFontFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }
  return GoogleFonts.dmSans(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
    letterSpacing: letterSpacing,
  ).copyWith(fontFamilyFallback: appFontFallback);
}

TextStyle _productNameStyle({
  double fontSize = 18,
  FontWeight fontWeight = FontWeight.w700,
  Color color = _onInk,
}) {
  return GoogleFonts.spaceGrotesk(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
  ).copyWith(fontFamilyFallback: appFontFallback);
}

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
        const _HomeClosingCtaSection(),
      ],
    );
  }
}

class _SectionBand extends StatelessWidget {
  const _SectionBand({
    required this.backgroundColor,
    required this.child,
    this.isHero = false,
  });

  final Color backgroundColor;
  final Widget child;
  final bool isHero;

  @override
  Widget build(BuildContext context) {
    final responsive = CorporateResponsive.of(context);
    final horizontal = responsive.isMobile ? 16.0 : 32.0;
    final top = isHero
        ? (responsive.isBrowser ? 112.0 : 72.0)
        : (responsive.isBrowser ? 104.0 : 72.0);
    final bottom = isHero
        ? (responsive.isBrowser ? 120.0 : 80.0)
        : (responsive.isBrowser ? 104.0 : 72.0);

    return Container(
      width: double.infinity,
      color: backgroundColor,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Padding(
            padding: EdgeInsets.fromLTRB(horizontal, top, horizontal, bottom),
            child: child,
          ),
        ),
      ),
    );
  }
}

class _PrimaryCtaButton extends StatelessWidget {
  const _PrimaryCtaButton({required this.label, required this.onPressed});

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: _accent,
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: _textStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      child: Text(label),
    );
  }
}

class _LinkArrow extends StatelessWidget {
  const _LinkArrow({
    required this.label,
    required this.onTap,
    this.color = _ink,
  });

  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      button: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Container(
            padding: const EdgeInsets.only(bottom: 2),
            decoration: BoxDecoration(
              border: Border(bottom: BorderSide(color: color, width: 2)),
            ),
            child: Text(
              label,
              style: _textStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeHeroSection extends StatelessWidget {
  const _HomeHeroSection({required this.onSeeHowItWorks});

  final VoidCallback onSeeHowItWorks;

  @override
  Widget build(BuildContext context) {
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final heroSize = responsive.isMobile
        ? 34.0
        : responsive.isTablet
        ? 46.0
        : 58.0;
    final leadSize = responsive.isMobile ? 17.0 : 20.0;

    return _SectionBand(
      backgroundColor: _cream,
      isHero: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '운영 자동화 제품 · 현장 맞춤 AI 구축',
              en: 'Ops Automation Products · Custom AI Delivery',
            ),
            style: _textStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: _muted,
            ),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: Text(
              LocalizationService.pick(
                ko: '운영팀이 반복하던 일을\nAI 워크플로우로 바꿉니다.',
                en: 'Turn repetitive ops work into approved AI workflows.',
              ),
              style: _textStyle(
                fontSize: heroSize,
                fontWeight: FontWeight.w800,
                color: _ink,
                height: isKorean ? 1.18 : 1.12,
                letterSpacing: -0.02 * heroSize,
              ),
            ),
          ),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 660),
            child: Text(
              LocalizationService.pick(
                ko: 'AINSOFT는 운영 자동화 제품(AISOpsFlow · Ainsoft RAG)과 현장에 맞춘 AI 구축 서비스를 제공합니다.',
                en: 'AINSOFT delivers ops automation products (AISOpsFlow · Ainsoft RAG) and custom AI systems built for your environment.',
              ),
              style: _textStyle(
                fontSize: leadSize,
                fontWeight: FontWeight.w400,
                color: _ink2,
                height: isKorean ? 1.6 : 1.55,
              ),
            ),
          ),
          const SizedBox(height: 36),
          Wrap(
            spacing: 20,
            runSpacing: 16,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              _PrimaryCtaButton(
                label: LocalizationService.pick(ko: '도입 문의', en: 'Contact'),
                onPressed: RouteManager.toContact,
              ),
              _LinkArrow(
                label: LocalizationService.pick(
                  ko: '어떻게 동작하나요 →',
                  en: 'See how it works →',
                ),
                onTap: onSeeHowItWorks,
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
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = responsive.isMobile
        ? 26.0
        : responsive.isTablet
        ? 32.0
        : 38.0;

    final productCard = _OfferCard(
      equalHeight: !responsive.isMobile,
      kind: LocalizationService.pick(ko: '자체 제품', en: 'Products'),
      title: LocalizationService.pick(
        ko: '운영 자동화·지식검색 제품',
        en: 'Ops Automation & Embedded RAG Products',
      ),
      description: LocalizationService.pick(
        ko: '반복되는 대응 절차는 자동으로 실행하고, 필요한 판단 근거는 바로 찾아줍니다.',
        en: 'Automate recurring response workflows and surface the operational context your team needs.',
      ),
      items: [
        _OfferSubItem(
          title: 'AISOpsFlow',
          useProductFont: true,
          subtitle: LocalizationService.pick(
            ko: '알림 → 승인 → 실행 → 보고 자동화',
            en: 'Alert → Approval → Execution → Report automation',
          ),
        ),
        _OfferSubItem(
          title: 'Ainsoft RAG',
          useProductFont: true,
          subtitle: LocalizationService.pick(
            ko: '매뉴얼 · 정책 · 장애 이력 검색',
            en: 'Manuals, policies & incident history search',
          ),
        ),
      ],
      supplement: LocalizationService.pick(
        ko: '함께 쓸 때 가장 강력하고, 하나씩 도입할 수도 있습니다.',
        en: 'Strongest together, or adopt either product independently.',
      ),
      linkLabel: LocalizationService.pick(
        ko: '제품 자세히 보기 →',
        en: 'Explore Products →',
      ),
      onTapLink: RouteManager.toProducts,
    );

    final serviceCard = _OfferCard(
      equalHeight: !responsive.isMobile,
      kind: LocalizationService.pick(ko: '맞춤 AI 구축', en: 'AI Services'),
      title: LocalizationService.pick(
        ko: '현장 맞춤 AI 구축',
        en: 'Custom On-Prem & Multimodal AI Delivery',
      ),
      description: LocalizationService.pick(
        ko: '이미지, 영상, 문서를 읽는 AI를 고객 현장과 데이터에 맞춰 설계하고 구축합니다.',
        en: 'Design and deploy vision, video, and document AI tailored to your data and infrastructure.',
      ),
      items: [
        _OfferSubItem(
          title: LocalizationService.pick(
            ko: '현장 시각 AI',
            en: 'Industrial Vision AI',
          ),
          useProductFont: false,
          subtitle: LocalizationService.pick(
            ko: '공정 이상 징후 · 안전관제 영상 분석',
            en: 'Process anomaly & safety video analysis',
          ),
        ),
        _OfferSubItem(
          title: LocalizationService.pick(
            ko: '문서 · 도면 AI',
            en: 'Document & Drawing AI',
          ),
          useProductFont: false,
          subtitle: LocalizationService.pick(
            ko: '기술 문서 · 검사 리포트 질의응답',
            en: 'Technical manual & inspection report Q&A',
          ),
        ),
      ],
      supplement: LocalizationService.pick(
        ko: 'PoC부터 사내 구축까지 단계별로 진행합니다.',
        en: 'Delivered step by step from scoped PoC to on-prem production.',
      ),
      linkLabel: LocalizationService.pick(
        ko: 'AI 구축 자세히 보기 →',
        en: 'Explore AI Services →',
      ),
      onTapLink: RouteManager.toServices,
    );

    return _SectionBand(
      backgroundColor: _surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: 'AINSOFT가 제공하는 두 가지',
              en: 'Two ways AINSOFT helps your team',
            ),
            style: _textStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: _ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '바로 도입하는 제품과, 우리 현장에 맞게 만드는 구축 서비스.',
              en: 'Ready-to-deploy products and custom AI built around your operations.',
            ),
            style: _textStyle(
              fontSize: 17,
              color: _muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 40),
          if (responsive.isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                productCard,
                const SizedBox(height: 20),
                serviceCard,
              ],
            )
          else
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: productCard),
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
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;

    return Container(
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: _ink,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            kind,
            style: _textStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: _onInkMuted,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: _textStyle(
              fontSize: 24,
              fontWeight: FontWeight.w700,
              color: _onInk,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: _textStyle(
              fontSize: 16,
              color: _onInkMuted,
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
            style: _textStyle(
              fontSize: 14,
              color: _onInkMuted,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 20),
          if (equalHeight) const Spacer(),
          _LinkArrow(label: linkLabel, onTap: onTapLink, color: _onInk),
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
                ? _productNameStyle(fontSize: 18, color: _onInk)
                : _textStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: _onInk,
                  ),
          ),
          const SizedBox(height: 6),
          Text(
            item.subtitle,
            style: _textStyle(
              fontSize: 14,
              color: _onInkMuted,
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
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = responsive.isMobile
        ? 26.0
        : responsive.isTablet
        ? 32.0
        : 38.0;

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

    return _SectionBand(
      backgroundColor: _cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '알림이 오면, 다음 일은 워크플로우가 합니다',
              en: 'When an alert fires, the workflow takes over',
            ),
            style: _textStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: _ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '운영팀은 반복 작업 대신 승인과 판단에만 집중합니다.',
              en: 'Your ops team focuses on judgment and approval instead of repetitive handoffs.',
            ),
            style: _textStyle(
              fontSize: 17,
              color: _muted,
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
          _LinkArrow(
            label: LocalizationService.pick(
              ko: '개발자를 위한 아키텍처 보기 →',
              en: 'Explore Product Architecture →',
            ),
            onTap: RouteManager.toProducts,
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

    final borderSide = BorderSide(color: step.isHuman ? _ink : _line);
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
          color: step.isHuman ? _ink : _surface,
          borderRadius: borderRadius,
          border: border,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              step.number,
              style: _productNameStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: step.isHuman ? _onInkMuted : _muted,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              step.title,
              style: _textStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: step.isHuman ? _onInk : _ink,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              step.description,
              style: _textStyle(
                fontSize: 14,
                color: step.isHuman ? _onInkMuted : _muted,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: step.isHuman
                    ? Colors.white.withValues(alpha: 0.14)
                    : _sand,
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                step.owner,
                style: _textStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: step.isHuman ? _onInk : _ink2,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ScenarioData {
  const _ScenarioData({
    required this.who,
    required this.category,
    required this.title,
    required this.before,
    required this.after,
  });

  final String who;
  final String category;
  final String title;
  final String before;
  final String after;
}

class _HomeScenariosSection extends StatelessWidget {
  const _HomeScenariosSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = responsive.isMobile
        ? 26.0
        : responsive.isTablet
        ? 32.0
        : 38.0;

    final scenarios = [
      _ScenarioData(
        who: LocalizationService.pick(
          ko: 'IT 운영 · 관제',
          en: 'IT Ops & Monitoring',
        ),
        category: LocalizationService.pick(ko: '제품', en: 'Products'),
        title: LocalizationService.pick(
          ko: '새벽 장애 알림',
          en: '3 AM Incident Alerts',
        ),
        before: LocalizationService.pick(
          ko: '당직자가 매뉴얼을 찾고, 담당자에게 전화하고, 직접 조치',
          en: 'On-call engineers dig through manuals, call owners, and run fixes manually.',
        ),
        after: LocalizationService.pick(
          ko: '근거와 조치안이 함께 도착하고, 승인 한 번으로 실행',
          en: 'Context and a remediation plan arrive together — one approval executes and reports.',
        ),
      ),
      _ScenarioData(
        who: LocalizationService.pick(
          ko: '제조 · 안전관제',
          en: 'Manufacturing & Safety',
        ),
        category: LocalizationService.pick(ko: 'AI 구축', en: 'AI Services'),
        title: LocalizationService.pick(
          ko: '매일 쌓이는 검사 이미지',
          en: 'Daily Inspection Imagery',
        ),
        before: LocalizationService.pick(
          ko: '검사자가 이미지와 영상을 하나씩 눈으로 확인',
          en: 'Inspectors manually review thousands of images and video feeds frame by frame.',
        ),
        after: LocalizationService.pick(
          ko: 'AI가 이상 징후만 골라 근거와 함께 알림',
          en: 'Vision AI flags only anomalies with visual evidence for rapid review.',
        ),
      ),
      _ScenarioData(
        who: LocalizationService.pick(
          ko: '규제 산업 · 온프레미스',
          en: 'Regulated On-Premises',
        ),
        category: LocalizationService.pick(
          ko: '제품 + AI 구축',
          en: 'Products + AI Services',
        ),
        title: LocalizationService.pick(
          ko: '데이터를 밖으로 못 내보내는 환경',
          en: 'Air-Gapped & Restricted Data',
        ),
        before: LocalizationService.pick(
          ko: '보안 정책 때문에 자동화와 AI 도입을 미룸',
          en: 'Strict data policies stall automation and AI initiatives indefinitely.',
        ),
        after: LocalizationService.pick(
          ko: '실행과 검색 모두 사내에서, 권한 통제 안에서',
          en: 'Execution and search run inside your network under existing access controls.',
        ),
      ),
    ];

    return _SectionBand(
      backgroundColor: _surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '이런 팀에서 달라집니다',
              en: 'How daily operations change',
            ),
            style: _textStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: _ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '도입 전과 후, 운영팀의 하루가 어떻게 바뀌는지.',
              en: 'Before and after adopting AINSOFT across real team workflows.',
            ),
            style: _textStyle(
              fontSize: 17,
              color: _muted,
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
                  Expanded(child: _ScenarioItem(scenario: scenarios[i])),
                ],
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < scenarios.length; i++) ...[
                  if (i > 0) const SizedBox(height: 28),
                  _ScenarioItem(scenario: scenarios[i]),
                ],
              ],
            ),
        ],
      ),
    );
  }
}

class _ScenarioItem extends StatelessWidget {
  const _ScenarioItem({required this.scenario});

  final _ScenarioData scenario;

  @override
  Widget build(BuildContext context) {
    final beforeLabel = LocalizationService.pick(ko: '전', en: 'Before');
    final afterLabel = LocalizationService.pick(ko: '후', en: 'After');

    return Container(
      padding: const EdgeInsets.only(top: 18),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: _ink, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '${scenario.who} (${scenario.category})',
            style: _textStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: _muted,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            scenario.title,
            style: _textStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: _ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 14),
          _BeforeAfterRow(
            tag: beforeLabel,
            text: scenario.before,
            isAfter: false,
          ),
          const SizedBox(height: 10),
          _BeforeAfterRow(
            tag: afterLabel,
            text: scenario.after,
            isAfter: true,
          ),
        ],
      ),
    );
  }
}

class _BeforeAfterRow extends StatelessWidget {
  const _BeforeAfterRow({
    required this.tag,
    required this.text,
    required this.isAfter,
  });

  final String tag;
  final String text;
  final bool isAfter;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: LocalizationService.isKorean ? 28 : 52,
          child: Text(
            tag,
            style: _textStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isAfter ? _ink : _muted,
              height: 1.7,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: _textStyle(
              fontSize: 15,
              fontWeight: isAfter ? FontWeight.w500 : FontWeight.w400,
              color: isAfter ? _ink : _muted,
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeAssuranceSection extends StatelessWidget {
  const _HomeAssuranceSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final titleSize = responsive.isMobile
        ? 26.0
        : responsive.isTablet
        ? 32.0
        : 38.0;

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

    return _SectionBand(
      backgroundColor: _cream,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            LocalizationService.pick(
              ko: '도입이 부담스럽지 않도록',
              en: 'Built for low-friction adoption',
            ),
            style: _textStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: _ink,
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
          style: _textStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: _ink,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          body,
          style: _textStyle(
            fontSize: 15,
            color: _muted,
            height: 1.6,
          ),
        ),
      ],
    );
  }
}

class _HomeClosingCtaSection extends StatelessWidget {
  const _HomeClosingCtaSection();

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = responsive.isMobile
        ? 26.0
        : responsive.isTablet
        ? 32.0
        : 38.0;

    return _SectionBand(
      backgroundColor: _surface,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            children: [
              Text(
                LocalizationService.pick(
                  ko: '우리 팀의 반복 업무부터 함께 정리해 보세요',
                  en: 'Start by mapping your team\'s most repetitive workflow',
                ),
                textAlign: TextAlign.center,
                style: _textStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w800,
                  color: _ink,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                LocalizationService.pick(
                  ko: '현재 운영 흐름이나 현장 데이터를 들려주시면, 자동화와 AI가 들어갈 지점을 같이 찾아드립니다.',
                  en: 'Share your current ops flow or data environment, and we will identify where automation and AI fit best.',
                ),
                textAlign: TextAlign.center,
                style: _textStyle(
                  fontSize: 17,
                  color: _muted,
                  height: isKorean ? 1.6 : 1.55,
                ),
              ),
              const SizedBox(height: 32),
              _PrimaryCtaButton(
                label: LocalizationService.pick(ko: '도입 문의', en: 'Contact'),
                onPressed: RouteManager.toContact,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
