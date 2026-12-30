import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';

const _ink = Color(0xFF0F2A2B);
const _muted = Color(0xFF536D6D);

void _scrollShellToTop(BuildContext context) {
  final controller = PrimaryScrollController.maybeOf(context);
  if (controller == null || !controller.hasClients) return;
  controller.jumpTo(0);
}

class AppShellBottomNavBar extends StatelessWidget {
  const AppShellBottomNavBar({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final isKorean = LocalizationService.isKorean;
    final items = <BottomNavItem>[
      BottomNavItem(
        label: LocalizationService.pick(ko: '홈', en: 'Home'),
        route: RouteManager.initialRoute,
        icon: Icons.home_rounded,
      ),
      BottomNavItem(
        label: LocalizationService.pick(ko: '서비스', en: 'Services'),
        route: RouteManager.servicesRoute,
        icon: Icons.apps_rounded,
      ),
      BottomNavItem(
        label: LocalizationService.pick(ko: '솔루션', en: 'Solutions'),
        route: RouteManager.solutionsRoute,
        icon: Icons.verified_user_rounded,
      ),
      BottomNavItem(
        label: LocalizationService.pick(ko: '블로그', en: 'Blog'),
        route: RouteManager.postsRoute,
        icon: Icons.article_rounded,
      ),
      BottomNavItem(
        label: LocalizationService.pick(ko: '회사 소개', en: 'About'),
        route: RouteManager.aboutRoute,
        icon: Icons.info_outline_rounded,
      ),
    ];

    return SafeArea(
      top: false,
      child: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        height: 64,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: _ink.withValues(alpha: 0.08),
          ),
          boxShadow: const [
            BoxShadow(
              color: Color(0x140F2A2B),
              blurRadius: 20,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: items.map((item) {
            final active = _isActive(item.route);
            final color = active ? _ink : _muted;
            final labelStyle = isKorean
                ? TextStyle(
                    fontFamily: 'Noto Sans KR',
                    fontFamilyFallback: appFontFallback,
                    fontSize: 10,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: color,
                  )
                : GoogleFonts.dmSans(
                    fontSize: 10,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: color,
                  ).copyWith(fontFamilyFallback: appFontFallback);

            return Expanded(
              child: Semantics(
                button: true,
                selected: active,
                label: item.label,
                child: InkWell(
                  onTap: () => _navigate(context, item.route),
                  borderRadius: BorderRadius.circular(18),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.icon, color: color, size: 22),
                        const SizedBox(height: 4),
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: labelStyle,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  bool _isActive(String route) {
    if (route == RouteManager.initialRoute) {
      return currentRoute == RouteManager.initialRoute ||
          currentRoute == RouteManager.homeRoute;
    }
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

class BottomNavItem {
  const BottomNavItem({
    required this.label,
    required this.route,
    required this.icon,
  });

  final String label;
  final String route;
  final IconData icon;
}
