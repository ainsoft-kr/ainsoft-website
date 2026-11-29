import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/infrastructure/links/external_link_opener.dart';
import '/core/routing/route_manager.dart';
import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';

/// Design tokens matching DESIGN.md.
abstract final class EditorialColors {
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

TextStyle editorialTextStyle({
  required double fontSize,
  FontWeight fontWeight = FontWeight.w400,
  Color color = EditorialColors.ink,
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

TextStyle editorialProductNameStyle({
  double fontSize = 18,
  FontWeight fontWeight = FontWeight.w700,
  Color color = EditorialColors.ink,
}) {
  return GoogleFonts.spaceGrotesk(
    fontSize: fontSize,
    fontWeight: fontWeight,
    color: color,
  ).copyWith(fontFamilyFallback: appFontFallback);
}

double editorialHeroTitleSize(CorporateResponsive responsive) {
  if (responsive.isMobile) return 32.0;
  if (responsive.isTablet) return 44.0;
  return 54.0;
}

double editorialSectionTitleSize(CorporateResponsive responsive) {
  if (responsive.isMobile) return 26.0;
  if (responsive.isTablet) return 32.0;
  return 38.0;
}

class EditorialSectionBand extends StatelessWidget {
  const EditorialSectionBand({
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
    final responsive = CorporateResponsive.of(context);
    final gutter = responsive.isMobile ? 16.0 : 32.0;

    if (isHero) {
      final top = compact
          ? (responsive.isBrowser ? 52.0 : 32.0)
          : (responsive.isBrowser ? 88.0 : 48.0);
      final bottom = compact
          ? (responsive.isBrowser ? 36.0 : 24.0)
          : (responsive.isBrowser ? 64.0 : 40.0);

      return SizedBox(
        width: double.infinity,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1120),
            child: Padding(
              padding: EdgeInsets.fromLTRB(gutter, top, gutter, bottom),
              child: child,
            ),
          ),
        ),
      );
    }

    final isDark = backgroundColor == EditorialColors.ink;
    final verticalMargin = responsive.isMobile ? 12.0 : 16.0;
    final innerHorizontal = responsive.isMobile ? 20.0 : 48.0;
    final innerVertical = responsive.isMobile ? 36.0 : 56.0;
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
              border: isDark ? null : Border.all(color: EditorialColors.line),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? EditorialColors.shadowDark
                      : EditorialColors.shadow,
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
class EditorialPrimaryCtaButton extends StatelessWidget {
  const EditorialPrimaryCtaButton({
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
        backgroundColor: EditorialColors.accent,
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: editorialTextStyle(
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
class EditorialLinkArrow extends StatelessWidget {
  const EditorialLinkArrow({
    super.key,
    required this.label,
    required this.onTap,
    this.color = EditorialColors.ink,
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
              style: editorialTextStyle(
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
class EditorialRepoLinkButton extends StatelessWidget {
  const EditorialRepoLinkButton({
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
          foregroundColor: EditorialColors.onInk,
          backgroundColor: Colors.white.withValues(alpha: 0.04),
          side: const BorderSide(color: EditorialColors.lineOnInk),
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
                    style: editorialProductNameStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: EditorialColors.onInk,
                    ),
                  ),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: editorialTextStyle(
                        fontSize: 13,
                        color: EditorialColors.onInkMuted,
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
              color: EditorialColors.onInkMuted,
            ),
          ],
        ),
      ),
    );
  }
}

class EditorialPageHero extends StatelessWidget {
  const EditorialPageHero({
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
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final heroSize = editorialHeroTitleSize(responsive);
    final leadSize = responsive.isMobile ? 17.0 : 20.0;
    final hasSecondary = secondaryLabel != null && onSecondaryTap != null;

    return EditorialSectionBand(
      backgroundColor: Colors.transparent,
      isHero: true,
      compact: compact,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            eyebrow,
            style: editorialTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialColors.muted,
            ),
          ),
          const SizedBox(height: 16),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 780),
            child: Text(
              title,
              style: editorialTextStyle(
                fontSize: heroSize,
                fontWeight: FontWeight.w800,
                color: EditorialColors.ink,
                height: isKorean ? 1.18 : 1.12,
                letterSpacing: -0.02 * heroSize,
              ),
            ),
          ),
          const SizedBox(height: 22),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 680),
            child: Text(
              lead,
              style: editorialTextStyle(
                fontSize: leadSize,
                color: EditorialColors.ink2,
                height: isKorean ? 1.6 : 1.55,
              ),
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
                  EditorialPrimaryCtaButton(
                    label: LocalizationService.pick(
                      ko: '도입 문의',
                      en: 'Contact',
                    ),
                    onPressed: RouteManager.toContact,
                  ),
                if (hasSecondary)
                  EditorialLinkArrow(
                    label: secondaryLabel!,
                    onTap: onSecondaryTap!,
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class EditorialClosingCtaSection extends StatelessWidget {
  const EditorialClosingCtaSection({
    super.key,
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = CorporateResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final titleSize = editorialSectionTitleSize(responsive);

    return EditorialSectionBand(
      backgroundColor: EditorialColors.surface,
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 680),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: editorialTextStyle(
                  fontSize: titleSize,
                  fontWeight: FontWeight.w800,
                  color: EditorialColors.ink,
                  height: 1.25,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: editorialTextStyle(
                  fontSize: 17,
                  color: EditorialColors.muted,
                  height: isKorean ? 1.6 : 1.55,
                ),
              ),
              const SizedBox(height: 32),
              EditorialPrimaryCtaButton(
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

class EditorialScenarioCard extends StatelessWidget {
  const EditorialScenarioCard({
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
        border: Border(top: BorderSide(color: EditorialColors.ink, width: 3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '$who ($category)',
            style: editorialTextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialColors.muted,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: editorialTextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w700,
              color: EditorialColors.ink,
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
            style: editorialTextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: isAfter ? EditorialColors.ink : EditorialColors.muted,
              height: 1.7,
            ),
          ),
        ),
        Expanded(
          child: Text(
            text,
            style: editorialTextStyle(
              fontSize: 15,
              fontWeight: isAfter ? FontWeight.w500 : FontWeight.w400,
              color: isAfter ? EditorialColors.ink : EditorialColors.muted,
              height: 1.55,
            ),
          ),
        ),
      ],
    );
  }
}

class EditorialLanguageBadge extends StatelessWidget {
  const EditorialLanguageBadge({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: EditorialColors.sand,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        label,
        style: editorialProductNameStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: EditorialColors.ink2,
        ),
      ),
    );
  }
}
