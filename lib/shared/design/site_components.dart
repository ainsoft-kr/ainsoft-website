import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/infrastructure/links/external_link_opener.dart';
import '/core/routing/route_manager.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';

/// Design tokens matching DESIGN.md.
abstract final class SiteColors {
  static const ink = Color(0xFF0F2A2B);
  static const ink2 = Color(0xFF224142);
  static const muted = Color(0xFF536D6D);
  static const cream = Color(0xFFF7F2EA);
  static const sand = Color(0xFFEFE6D8);
  static const surface = Color(0xFFFFFFFF);
  static const accent = Color(0xFFC86E42);
  static const onInk = Color(0xFFF7F2EA);
  static const onInkMuted = Color(0xFFBFD0C8);
  static const line = Color(0x140F2A2B);
  static const lineOnInk = Color(0x29F7F2EA);
  static const shadow = Color(0x140F2A2B);
  static const shadowDark = Color(0x1C0F2A2B);
}

TextStyle siteTextStyle({
  required double fontSize,
  FontWeight fontWeight = FontWeight.w400,
  Color color = SiteColors.ink,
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

TextStyle siteBrandTextStyle({
  double fontSize = 18,
  FontWeight fontWeight = FontWeight.w700,
  Color color = SiteColors.ink,
}) {
  return GoogleFonts.spaceGrotesk(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
  ).copyWith(fontFamilyFallback: appFontFallback);
}

double siteHeroTitleSize(AppShellResponsive responsive) {
  if (responsive.isMobile) return 32.0;
  if (responsive.isTablet) return 44.0;
  return 54.0;
}

double siteSectionTitleSize(AppShellResponsive responsive) {
  if (responsive.isMobile) return 26.0;
  if (responsive.isTablet) return 32.0;
  return 38.0;
}

class PageSection extends StatelessWidget {
  const PageSection({
    super.key,
    required this.backgroundColor,
    required this.child,
    this.isHero = false,
    this.compact = false,
  });

  final Color backgroundColor;
  final Widget child;
  final bool isHero;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final responsive = AppShellResponsive.of(context);
    final gutter = responsive.isMobile ? 16.0 : 32.0;

    final isDark = backgroundColor == SiteColors.ink;
    final verticalMargin = responsive.isMobile ? 12.0 : 16.0;
    final innerHorizontal = responsive.isMobile ? 20.0 : 48.0;
    final innerVertical = isHero
        ? (compact
              ? (responsive.isBrowser ? 44.0 : 28.0)
              : (responsive.isBrowser ? 68.0 : 40.0))
        : (responsive.isMobile ? 36.0 : 56.0);
    final radius = responsive.isMobile ? 24.0 : 32.0;

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: gutter,
        vertical: verticalMargin,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1120),
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.symmetric(
              horizontal: innerHorizontal,
              vertical: innerVertical,
            ),
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(radius),
              border: isDark ? null : Border.all(color: SiteColors.line),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? SiteColors.shadowDark
                      : SiteColors.shadow,
                  blurRadius: 30,
                  offset: const Offset(0, 16),
                ),
              ],
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Primary accent CTA button — reserved exclusively for Contact actions.
class PrimaryCtaButton extends StatelessWidget {
  const PrimaryCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: SiteColors.accent,
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: siteTextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: Colors.white,
        ),
      ),
      child: Text(label),
    );
  }
}

/// Underlined link-arrow for secondary navigation and in-page anchors.
class TextLinkArrow extends StatelessWidget {
  const TextLinkArrow({
    super.key,
    required this.label,
    required this.onTap,
    this.color = SiteColors.ink,
  });

  final String label;
  final VoidCallback onTap;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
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
              style: siteTextStyle(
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

/// Outlined button on dark ink surfaces for external GitHub repositories.
class RepoLinkButton extends StatelessWidget {
  const RepoLinkButton({
    super.key,
    required this.label,
    required this.url,
    this.subtitle,
  });

  final String label;
  final String url;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      link: true,
      label: label,
      child: OutlinedButton(
        onPressed: () => openExternalUrl(url),
        style: OutlinedButton.styleFrom(
          foregroundColor: SiteColors.onInk,
          backgroundColor: Colors.white.withValues(alpha: 0.04),
          side: const BorderSide(color: SiteColors.lineOnInk),
          elevation: 0,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: siteBrandTextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: SiteColors.onInk,
                    ),
                  ),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: siteTextStyle(
                        fontSize: 13,
                        color: SiteColors.onInkMuted,
                        height: 1.4,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(
              Icons.open_in_new_rounded,
              size: 16,
              color: SiteColors.onInkMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class PageHero extends StatelessWidget {
  const PageHero({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.lead,
    this.showContactCta = true,
    this.compact = false,
    this.secondaryLabel,
    this.onSecondaryTap,
  });

  final String eyebrow;
  final String title;
  final String lead;
  final bool showContactCta;
  final bool compact;
  final String? secondaryLabel;
  final VoidCallback? onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final heroSize = siteHeroTitleSize(responsive);
    final leadSize = responsive.isMobile ? 17.0 : 20.0;
    final hasSecondary = secondaryLabel != null && onSecondaryTap != null;

    return PageSection(
      backgroundColor: SiteColors.ink,
      isHero: true,
      compact: compact,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow,
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.onInkMuted,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            title,
            style: siteTextStyle(
              fontSize: heroSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.onInk,
              height: isKorean ? 1.18 : 1.12,
              letterSpacing: -0.02 * heroSize,
            ),
          ),
          const SizedBox(height: 22),
          Text(
            lead,
            style: siteTextStyle(
              fontSize: leadSize,
              color: SiteColors.onInkMuted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          if (showContactCta || hasSecondary) ...[
            const SizedBox(height: 36),
            Wrap(
              spacing: 20,
              runSpacing: 16,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (showContactCta)
                  PrimaryCtaButton(
                    label: LocalizationService.pick(
                      ko: '도입 문의',
                      en: 'Contact',
                    ),
                    onPressed: RouteManager.toContact,
                  ),
                if (hasSecondary)
                  TextLinkArrow(
                    label: secondaryLabel!,
                    onTap: onSecondaryTap!,
                    color: SiteColors.onInk,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class ClosingCtaSection extends StatelessWidget {
  const ClosingCtaSection({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = siteSectionTitleSize(responsive);

    return PageSection(
      backgroundColor: SiteColors.surface,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: siteTextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              color: SiteColors.ink,
              height: 1.25,
            ),
          ),
          const SizedBox(height: 14),
          Text(
            subtitle,
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.muted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
          const SizedBox(height: 32),
          PrimaryCtaButton(
            label: LocalizationService.pick(ko: '도입 문의', en: 'Contact'),
            onPressed: RouteManager.toContact,
          ),
        ],
      ),
    );
  }
}

class ScenarioCard extends StatelessWidget {
  const ScenarioCard({
    super.key,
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

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final beforeLabel = LocalizationService.pick(ko: '전', en: 'Before');
    final afterLabel = LocalizationService.pick(ko: '후', en: 'After');

    return Container(
      padding: const EdgeInsets.only(top: 18),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: SiteColors.ink, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$who ($category)',
            style: siteTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: SiteColors.muted,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: siteTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: SiteColors.ink,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 14),
          _BeforeAfterLine(tag: beforeLabel, text: before, isAfter: false),
          const SizedBox(height: 10),
          _BeforeAfterLine(tag: afterLabel, text: after, isAfter: true),
        ],
      ),
    );
  }
}

class _BeforeAfterLine extends StatelessWidget {
  const _BeforeAfterLine({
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
            style: siteTextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isAfter ? SiteColors.ink : SiteColors.muted,
              height: 1.7,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: siteTextStyle(
              fontSize: 15,
              fontWeight: isAfter ? FontWeight.w500 : FontWeight.w400,
              color: isAfter ? SiteColors.ink : SiteColors.muted,
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
}

class LanguageBadge extends StatelessWidget {
  const LanguageBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: SiteColors.sand,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: siteBrandTextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: SiteColors.ink2,
        ),
      ),
    );
  }
}
