import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/controllers/localization_view_model.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';
import '/shared/design/design.dart';
import '../app_shell_responsive.dart';
import 'contact_button.dart';

const _ink = Color(0xFF0F2A2B);
const _ink2 = Color(0xFF224142);
const _muted = Color(0xFF536D6D);
const _cream = Color(0xFFF7F2EA);
const _line = Color(0x140F2A2B);

void _scrollShellToTop(BuildContext context) {
  final controller = PrimaryScrollController.maybeOf(context);
  if (controller == null || !controller.hasClients) return;
  controller.jumpTo(0);
}

LocalizationViewModel? _maybeLocaleViewModel() {
  try {
    return inject<LocalizationViewModel>();
  } catch (_) {
    return null;
  }
}

TextStyle _shellTextStyle({
  required double fontSize,
  required FontWeight fontWeight,
  required Color color,
}) {
  if (LocalizationService.isKorean) {
    return TextStyle(
      fontFamily: 'Noto Sans KR',
      fontFamilyFallback: appFontFallback,
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }
  return GoogleFonts.dmSans(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
  ).copyWith(fontFamilyFallback: appFontFallback);
}

List<AppShellNavItem> _primaryNavItems() => [
  AppShellNavItem(
    label: LocalizationService.pick(ko: '서비스', en: 'Services'),
    route: RouteManager.servicesRoute,
    children: [
      AppShellNavItem(
        label: LocalizationService.pick(ko: 'onsai (온사이)', en: 'onsai'),
        route: RouteManager.onsaiServiceRoute,
      ),
      AppShellNavItem(
        label: LocalizationService.pick(ko: '하이브마당', en: 'Hive Madang'),
        route: RouteManager.hiveServiceRoute,
      ),
    ],
  ),
  AppShellNavItem(
    label: LocalizationService.pick(ko: '솔루션', en: 'Solutions'),
    route: RouteManager.solutionsRoute,
  ),
  AppShellNavItem(
    label: LocalizationService.pick(ko: '기술 블로그', en: 'Blog'),
    route: RouteManager.postsRoute,
  ),
  AppShellNavItem(
    label: LocalizationService.pick(ko: '회사 소개', en: 'About'),
    route: RouteManager.aboutRoute,
  ),
];

class AppShellHeader extends StatelessWidget {
  const AppShellHeader({super.key, required this.currentRoute});

  final String currentRoute;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final items = _primaryNavItems();

    return Padding(
      padding: EdgeInsets.fromLTRB(
        responsive.isMobile ? 16 : 32,
        responsive.isMobile ? 12 : 16,
        responsive.isMobile ? 16 : 32,
        responsive.isMobile ? 8 : 12,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: responsive.isMobile ? 12 : 20,
              vertical: responsive.isMobile ? 8 : 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.84),
              borderRadius: BorderRadius.circular(
                responsive.isMobile ? 18 : 24,
              ),
              border: Border.all(color: _line),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x140F2A2B),
                  blurRadius: 30,
                  offset: Offset(0, 12),
                ),
              ],
            ),
            child: responsive.isBrowser
                ? Row(
                    children: [
                      const BrandMark(isMobile: false),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                for (final item in items) ...[
                                  if (item.children.isNotEmpty)
                                    _AppShellNavDropdown(
                                      item: item,
                                      active: _isActive(item.route),
                                      currentRoute: currentRoute,
                                      onSelectRoute: (route) =>
                                          _navigate(context, route),
                                    )
                                  else
                                    AppShellNavLink(
                                      label: item.label,
                                      active: _isActive(item.route),
                                      onTap: () =>
                                          _navigate(context, item.route),
                                    ),
                                  const SizedBox(width: 4),
                                ],
                                const SizedBox(width: 8),
                                const LanguageToggle(),
                                const SizedBox(width: 12),
                                const ContactButton(
                                  fullWidth: false,
                                  compact: true,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      BrandMark(isMobile: responsive.isMobile),
                      const Spacer(),
                      const ContactButton(fullWidth: false, compact: true),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: LocalizationService.pick(
                          ko: '메뉴 열기',
                          en: 'Open navigation',
                        ),
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.all(6),
                        constraints: const BoxConstraints(
                          minWidth: 36,
                          minHeight: 36,
                        ),
                        onPressed: () => _openMobileMenu(context),
                        icon: const Icon(Icons.menu, color: _ink),
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }

  void _openMobileMenu(BuildContext context) {
    final localeVM = _maybeLocaleViewModel();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: _cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (sheetContext) {
        Widget buildContent() {
          final items = [
            AppShellNavItem(
              label: LocalizationService.pick(ko: '홈', en: 'Home'),
              route: RouteManager.initialRoute,
            ),
            ..._primaryNavItems(),
          ];

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      BrandMark(
                        isMobile: true,
                        onBeforeNavigate: () =>
                            Navigator.of(sheetContext).pop(),
                      ),
                      const Spacer(),
                      const LanguageToggle(),
                      const SizedBox(width: 4),
                      IconButton(
                        tooltip: LocalizationService.pick(
                          ko: '닫기',
                          en: 'Close',
                        ),
                        onPressed: () => Navigator.of(sheetContext).pop(),
                        icon: const Icon(Icons.close, color: _ink),
                      ),
                    ],
                  ),
                  const Divider(color: _line, height: 24),
                  for (final item in items) ...[
                    InkWell(
                      onTap: () {
                        Navigator.of(sheetContext).pop();
                        _navigate(context, item.route);
                      },
                      borderRadius: BorderRadius.circular(10),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            Text(
                              item.label,
                              style: _shellTextStyle(
                                fontSize: 16,
                                fontWeight: _isActive(item.route)
                                    ? FontWeight.w700
                                    : FontWeight.w500,
                                color: _isActive(item.route) ? _ink : _ink2,
                              ),
                            ),
                            if (_isActive(item.route)) ...[
                              const SizedBox(width: 8),
                              Container(
                                width: 6,
                                height: 6,
                                decoration: const BoxDecoration(
                                  color: _ink,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                    for (final child in item.children)
                      InkWell(
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          _navigate(context, child.route);
                        },
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 8, 8, 8),
                          child: Row(
                            children: [
                              Text(
                                '└  ${child.label}',
                                style: _shellTextStyle(
                                  fontSize: 14,
                                  fontWeight: currentRoute == child.route
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                  color: currentRoute == child.route
                                      ? _ink
                                      : _muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                  const SizedBox(height: 16),
                  ContactButton(
                    fullWidth: true,
                    onBeforeNavigate: () => Navigator.of(sheetContext).pop(),
                  ),
                ],
              ),
            ),
          );
        }

        if (localeVM == null) return buildContent();
        return AnimatedBuilder(
          animation: localeVM,
          builder: (_, _) => buildContent(),
        );
      },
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
    if (route == RouteManager.initialRoute) {
      RouteManager.toInitial();
      return;
    }
    RouteManager.offAll(route);
  }
}

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final isKorean = LocalizationService.isKorean;

    return Semantics(
      label: LocalizationService.pick(ko: '언어 전환', en: 'Switch language'),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: _line),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              label: 'KO',
              active: isKorean,
              semanticsLabel: '한국어',
              onTap: () => _switchTo('ko'),
            ),
            const Text(
              '|',
              style: TextStyle(fontSize: 12, color: _muted),
            ),
            _LanguageOption(
              label: 'EN',
              active: !isKorean,
              semanticsLabel: 'English',
              onTap: () => _switchTo('en'),
            ),
          ],
        ),
      ),
    );
  }

  void _switchTo(String code) {
    final localeVM = _maybeLocaleViewModel();
    if (localeVM != null) {
      localeVM.selectLanguageCode(code);
    } else {
      LocalizationService.changeLocale(code);
    }
  }
}

class _LanguageOption extends StatelessWidget {
  const _LanguageOption({
    required this.label,
    required this.active,
    required this.semanticsLabel,
    required this.onTap,
  });

  final String label;
  final bool active;
  final String semanticsLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: active,
      label: semanticsLabel,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          child: Text(
            label,
            style: GoogleFonts.spaceGrotesk(
              fontSize: 13,
              fontWeight: active ? FontWeight.w700 : FontWeight.w500,
              color: active ? _ink : _muted,
            ),
          ),
        ),
      ),
    );
  }
}

class BrandMark extends StatelessWidget {
  const BrandMark({super.key, required this.isMobile, this.onBeforeNavigate});

  final bool isMobile;
  final VoidCallback? onBeforeNavigate;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final size = isMobile ? 22.0 : 24.0;
    return Semantics(
      button: true,
      label: LocalizationService.pick(ko: 'AINSOFT 홈', en: 'AINSOFT Home'),
      child: InkWell(
        onTap: () {
          onBeforeNavigate?.call();
          _scrollShellToTop(context);
          RouteManager.toInitial();
        },
        borderRadius: BorderRadius.circular(8),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              AppAssets.logoPath,
              width: size,
              height: size,
              colorFilter: const ColorFilter.mode(_ink, BlendMode.srcIn),
            ),
            const SizedBox(width: 10),
            Text(
              'AINSOFT',
              style: GoogleFonts.spaceGrotesk(
                fontSize: isMobile ? 17 : 20,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.6,
                color: _ink,
              ).copyWith(fontFamilyFallback: appFontFallback),
            ),
          ],
        ),
      ),
    );
  }
}

class AppShellNavItem {
  const AppShellNavItem({
    required this.label,
    required this.route,
    this.children = const [],
  });

  final String label;
  final String route;
  final List<AppShellNavItem> children;
}

class _AppShellNavDropdown extends StatefulWidget {
  const _AppShellNavDropdown({
    required this.item,
    required this.active,
    required this.currentRoute,
    required this.onSelectRoute,
  });

  final AppShellNavItem item;
  final bool active;
  final String currentRoute;
  final ValueChanged<String> onSelectRoute;

  @override
  State<_AppShellNavDropdown> createState() => _AppShellNavDropdownState();
}

class _AppShellNavDropdownState extends State<_AppShellNavDropdown> {
  final OverlayPortalController _portalController = OverlayPortalController();
  final LayerLink _layerLink = LayerLink();
  Timer? _closeTimer;

  @override
  void dispose() {
    _closeTimer?.cancel();
    super.dispose();
  }

  void _openMenu() {
    _closeTimer?.cancel();
    if (!_portalController.isShowing) {
      _portalController.show();
    }
  }

  void _scheduleClose() {
    _closeTimer?.cancel();
    _closeTimer = Timer(const Duration(milliseconds: 120), () {
      if (mounted && _portalController.isShowing) {
        _portalController.hide();
      }
    });
  }

  void _toggleMenu() {
    _closeTimer?.cancel();
    if (_portalController.isShowing) {
      _portalController.hide();
    } else {
      _portalController.show();
    }
  }

  void _selectChild(String route) {
    _closeTimer?.cancel();
    _portalController.hide();
    widget.onSelectRoute(route);
  }

  @override
  Widget build(BuildContext context) {
    return CompositedTransformTarget(
      link: _layerLink,
      child: OverlayPortal(
        controller: _portalController,
        overlayChildBuilder: (overlayContext) => CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          targetAnchor: Alignment.bottomLeft,
          followerAnchor: Alignment.topLeft,
          child: Align(
            alignment: Alignment.topLeft,
            child: MouseRegion(
              onEnter: (_) => _openMenu(),
              onExit: (_) => _scheduleClose(),
              child: Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Material(
                  color: Colors.white,
                  elevation: 4,
                  shadowColor: const Color(0x180F2A2B),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: _line),
                  ),
                  child: IntrinsicWidth(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          for (final child in widget.item.children)
                            InkWell(
                              onTap: () => _selectChild(child.route),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 10,
                                ),
                                child: Text(
                                  child.label,
                                  style: _shellTextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                        widget.currentRoute == child.route
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                    color: widget.currentRoute == child.route
                                        ? _ink
                                        : _ink2,
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        child: MouseRegion(
          onEnter: (_) => _openMenu(),
          onExit: (_) => _scheduleClose(),
          child: TextButton(
            onPressed: _toggleMenu,
            style: TextButton.styleFrom(
              foregroundColor: widget.active ? _ink : _ink2,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(6),
              ),
            ),
            child: Container(
              padding: const EdgeInsets.only(bottom: 2),
              decoration: widget.active
                  ? const BoxDecoration(
                      border: Border(bottom: BorderSide(color: _ink, width: 2)),
                    )
                  : null,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.item.label,
                    style: _shellTextStyle(
                      fontSize: 15,
                      fontWeight: widget.active
                          ? FontWeight.w700
                          : FontWeight.w500,
                      color: widget.active ? _ink : _ink2,
                    ),
                  ),
                  const SizedBox(width: 2),
                  Icon(
                    Icons.keyboard_arrow_down_rounded,
                    size: 16,
                    color: widget.active ? _ink : _ink2,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AppShellNavLink extends StatelessWidget {
  const AppShellNavLink({
    super.key,
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      style: TextButton.styleFrom(
        foregroundColor: active ? _ink : _ink2,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
      ),
      child: Container(
        padding: const EdgeInsets.only(bottom: 2),
        decoration: active
            ? const BoxDecoration(
                border: Border(bottom: BorderSide(color: _ink, width: 2)),
              )
            : null,
        child: Text(
          label,
          style: _shellTextStyle(
            fontSize: 15,
            fontWeight: active ? FontWeight.w700 : FontWeight.w500,
            color: active ? _ink : _ink2,
          ),
        ),
      ),
    );
  }
}
