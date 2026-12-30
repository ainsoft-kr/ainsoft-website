import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';
import '../app_shell_responsive.dart';

const _ink = Color(0xFF0F2A2B);
const _onInk = Color(0xFFF7F2EA);
const _onInkMuted = Color(0xFFBFD0C8);

void _scrollShellToTop(BuildContext context) {
  final controller = PrimaryScrollController.maybeOf(context);
  if (controller == null || !controller.hasClients) return;
  controller.jumpTo(0);
}

TextStyle _footerTextStyle({
  required double fontSize,
  FontWeight fontWeight = FontWeight.w400,
  Color color = _onInkMuted,
  double? height,
}) {
  if (LocalizationService.isKorean) {
    return TextStyle(
      fontFamily: 'Noto Sans KR',
      fontFamilyFallback: appFontFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }
  return GoogleFonts.dmSans(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
    height: height,
  ).copyWith(fontFamilyFallback: appFontFallback);
}

class AppShellFooter extends StatelessWidget {
  const AppShellFooter({
    super.key,
    required this.responsive,
    required this.currentRoute,
  });

  final AppShellResponsive responsive;
  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Padding(
      padding: EdgeInsets.fromLTRB(
        responsive.isMobile ? 16 : 32,
        responsive.isMobile ? 16 : 24,
        responsive.isMobile ? 16 : 32,
        responsive.isMobile ? 20 : 32,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: responsive.isMobile ? 24 : 40,
              vertical: responsive.isMobile ? 36 : 48,
            ),
            decoration: BoxDecoration(
              color: _ink,
              borderRadius: BorderRadius.circular(
                responsive.isMobile ? 24 : 32,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x180F2A2B),
                  blurRadius: 32,
                  offset: Offset(0, 16),
                ),
              ],
            ),
            child: responsive.isBrowser
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Expanded(flex: 3, child: FooterBrandBlock()),
                      const SizedBox(width: 32),
                      Expanded(
                        flex: 2,
                        child: FooterLinkBlock(currentRoute: currentRoute),
                      ),
                      const SizedBox(width: 32),
                      const Expanded(flex: 2, child: FooterContactBlock()),
                    ],
                  )
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const FooterBrandBlock(),
                      const SizedBox(height: 28),
                      FooterLinkBlock(currentRoute: currentRoute),
                      const SizedBox(height: 28),
                      const FooterContactBlock(),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class FooterBrandBlock extends StatelessWidget {
  const FooterBrandBlock({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AINSOFT',
          style: GoogleFonts.spaceGrotesk(
            fontSize: 22,
            fontWeight: FontWeight.w700,
            color: _onInk,
          ).copyWith(fontFamilyFallback: appFontFallback),
        ),
        const SizedBox(height: 12),
        Text(
          LocalizationService.pick(
            ko: '엔터프라이즈 AI 에이전트 솔루션(AISOpsFlow · Ainsoft RAG)과 자체 서비스(온사이 · 하이브마당)를 만듭니다.',
            en: 'Enterprise AI agent solutions (AISOpsFlow · Ainsoft RAG) and live services (onsai · Hive Madang).',
          ),
          style: _footerTextStyle(fontSize: 14, height: 1.65),
        ),
        const SizedBox(height: 14),
        Text(
          LocalizationService.pick(
            ko: '사업자등록번호 206-29-47109',
            en: 'Business Reg. No. 206-29-47109',
          ),
          style: _footerTextStyle(fontSize: 13),
        ),
      ],
    );
  }
}

class FooterLinkBlock extends StatelessWidget {
  const FooterLinkBlock({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final links = <({String label, String route, bool indented})>[
      (
        label: LocalizationService.pick(ko: '서비스', en: 'Services'),
        route: RouteManager.servicesRoute,
        indented: false,
      ),
      (
        label: LocalizationService.pick(ko: 'onsai (온사이)', en: 'onsai'),
        route: RouteManager.onsaiServiceRoute,
        indented: true,
      ),
      (
        label: LocalizationService.pick(ko: '하이브마당', en: 'Hive Madang'),
        route: RouteManager.hiveServiceRoute,
        indented: true,
      ),
      (
        label: LocalizationService.pick(ko: '솔루션', en: 'Solutions'),
        route: RouteManager.solutionsRoute,
        indented: false,
      ),
      (
        label: LocalizationService.pick(ko: '기술 블로그', en: 'Blog'),
        route: RouteManager.postsRoute,
        indented: false,
      ),
      (
        label: LocalizationService.pick(ko: '회사 소개', en: 'About'),
        route: RouteManager.aboutRoute,
        indented: false,
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationService.pick(ko: '메뉴', en: 'Navigation'),
          style: _footerTextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: _onInk,
          ),
        ),
        const SizedBox(height: 12),
        for (final link in links)
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: Align(
              alignment: Alignment.centerLeft,
              child: InkWell(
                borderRadius: BorderRadius.circular(6),
                onTap: () => _navigate(context, link.route),
                child: Padding(
                  padding: EdgeInsets.fromLTRB(
                    link.indented ? 12 : 2,
                    6,
                    2,
                    6,
                  ),
                  child: Container(
                    padding: const EdgeInsets.only(bottom: 1),
                    decoration: _isActive(link.route)
                        ? const BoxDecoration(
                            border: Border(
                              bottom: BorderSide(color: _onInk, width: 1.5),
                            ),
                          )
                        : null,
                    child: Text(
                      link.indented ? '└ ${link.label}' : link.label,
                      style: _footerTextStyle(
                        fontSize: link.indented ? 13 : 14,
                        fontWeight: _isActive(link.route)
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: _isActive(link.route) ? _onInk : _onInkMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  bool _isActive(String route) {
    if (route == RouteManager.servicesRoute &&
        (currentRoute == RouteManager.servicesRoute ||
            currentRoute.startsWith('${RouteManager.servicesRoute}/'))) {
      return true;
    }
    if (route == RouteManager.solutionsRoute &&
        currentRoute == RouteManager.productsRoute) {
      return true;
    }
    return currentRoute == route ||
        (route == RouteManager.postsRoute &&
            currentRoute.startsWith('${RouteManager.postsRoute}/'));
  }

  void _navigate(BuildContext context, String route) {
    if (_isActive(route)) {
      _scrollShellToTop(context);
      return;
    }
    RouteManager.offAll(route);
  }
}

class FooterContactBlock extends StatelessWidget {
  const FooterContactBlock({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          LocalizationService.pick(ko: '연락처', en: 'Contact'),
          style: _footerTextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: _onInk,
          ),
        ),
        const SizedBox(height: 12),
        SelectableText(
          'admin@ain.ai.kr',
          style: _footerTextStyle(fontSize: 14),
        ),
        const SizedBox(height: 8),
        SelectableText(
          '+82 10-2146-0818',
          style: _footerTextStyle(fontSize: 14),
        ),
        const SizedBox(height: 8),
        Text(
          LocalizationService.pick(
            ko: '전라남도 나주시 그린로 154',
            en: '154, Green-ro, Naju-si, Jeollanam-do, Republic of Korea',
          ),
          style: _footerTextStyle(fontSize: 14, height: 1.55),
        ),
      ],
    );
  }
}
