import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';

void _scrollShellToTop(BuildContext context) {
  final controller = PrimaryScrollController.maybeOf(context);
  if (controller == null || !controller.hasClients) return;
  controller.jumpTo(0);
}

class ContactButton extends StatelessWidget {
  const ContactButton({
    super.key,
    required this.fullWidth,
    this.compact = false,
    this.onBeforeNavigate,
  });

  final bool fullWidth;
  final bool compact;
  final VoidCallback? onBeforeNavigate;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final isKorean = LocalizationService.isKorean;
    final label = LocalizationService.pick(ko: '도입 문의', en: 'Contact');
    final textStyle = isKorean
        ? TextStyle(
            fontFamily: 'Noto Sans KR',
            fontFamilyFallback: appFontFallback,
            fontSize: compact ? 14 : 15,
            fontWeight: FontWeight.w700,
          )
        : GoogleFonts.dmSans(
            fontSize: compact ? 14 : 15,
            fontWeight: FontWeight.w700,
          ).copyWith(fontFamilyFallback: appFontFallback);

    final button = FilledButton(
      onPressed: () {
        onBeforeNavigate?.call();
        _scrollShellToTop(context);
        RouteManager.toContact();
      },
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFFC86E42),
        foregroundColor: Colors.white,
        elevation: 0,
        shadowColor: Colors.transparent,
        padding: EdgeInsets.symmetric(
          horizontal: compact ? 14 : 22,
          vertical: compact ? 9 : 14,
        ),
        minimumSize: compact ? Size.zero : null,
        tapTargetSize: compact ? MaterialTapTargetSize.shrinkWrap : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        textStyle: textStyle,
      ),
      child: Text(label),
    );

    if (!fullWidth) return button;
    return SizedBox(width: double.infinity, child: button);
  }
}
