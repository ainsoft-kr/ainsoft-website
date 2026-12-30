<!-- bmad:context -->
<!-- Verified 2026-12-30 against 61ef918. Managed by bmad-project-context; edits inside this block are replaced on refresh. Keep anything you want preserved outside the markers. -->

## ainsoft_website

AINSOFT corporate website built with Flutter Web (`flutter_modular`, `responsive_framework`, `google_fonts`, `flutter_smooth_markdown`). Supports Korean (`ko`, default) and English (`en`) via live header switching, organized around a 4-menu IA (`서비스`, `솔루션`, `기술 블로그`, `회사 소개`) plus `KO | EN` and `도입 문의` CTA. UX visual and behavioral contracts live in `_bmad-output/planning-artifacts/ux-designs/ux-homepage-2026-10-25/DESIGN.md` and `EXPERIENCE.md`; implementation specs live in `_bmad-output/implementation-artifacts/`.

## Policy

- Pushing to `main` triggers immediate production deployment to GitHub Pages (`.github/workflows/deploy-pages.yml`) — never push without explicit user approval.
- Never hand-edit `assets/posts/manifest.json` — regenerate it with `dart tool/generate_posts_manifest.dart` after adding or editing `assets/posts/*.md`.
- Keep `web/CNAME` intact — CI copies it into `build/web/CNAME` during Pages deployment.

## Where things are

- App shell, header, `KO | EN` toggle, mobile bottom nav, and footer: `lib/shared/modules/app_shell/`
- Live platforms page (`/services` — `onsai`, `Hive Madang`): `lib/modules/services/`
- Enterprise AI agent execution & governance platform (`/solutions` — `AISOpsFlow`, `Ainsoft RAG`, and `/products` route alias): `lib/modules/solutions/`
- Shared site UI tokens and components: `lib/shared/design/site_components.dart`
- KO/EN localization state and `LocalizationService.pick(ko:, en:)`: `lib/modules/locale/`
- Zero-dependency web external link opener (`openExternalUrl`): `lib/core/infrastructure/links/external_link_opener.dart`
- Contact form server endpoint (`ApiConfig.mailSenderUrl`) and inquiry payload contract: `lib/core/config/api_config.dart`, `lib/modules/contact/`
- Editing UI layout or copy? Read `DESIGN.md` and `EXPERIENCE.md` under `_bmad-output/planning-artifacts/ux-designs/ux-homepage-2026-10-25/` first.

## Running and verifying

- Required toolchain (`pubspec.yaml`): Dart SDK `>=3.9.0 <4.0.0`, Flutter `>=3.41.0`.
- Run `flutter analyze` and `flutter test` directly (or via `make analyze` and `make test`).
- After adding new Hangul characters anywhere in `lib/`, regenerate the preloaded font subset:
  `git show 'cc95526^:google_fonts/NotoSansKR[wght].ttf' > /tmp/NotoSansKR-full.ttf && uv run --with fonttools python tool/subset_korean_font.py /tmp/NotoSansKR-full.ttf`
- After adding or modifying `assets/posts/*.md`, run `dart tool/generate_posts_manifest.dart` so local assets match CI.

## Conventions that differ from defaults

- Route navigation uses `RouteManager.offAll(route)` (`flutter_modular` 7) so browser URLs and `AppShellPage` stay synchronized; `/products` remains registered in `lib/app_module.dart` and aliases to `SolutionsPage` in `AppShellPage`.
- Reserve accent `#C86E42` (`SiteColors.accent`) exclusively for primary Contact CTA buttons; never use box shadows, pill chips, or non-numeric metric cards.
- `ContactInquiry.type` must always POST canonical Korean/server values (`도입 상담`, `PoC / Demo`, `Partnership`, `기타`) regardless of active UI language, and keep the hidden `website` honeypot field empty.
- Open external URLs (e.g., GitHub repos) through `openExternalUrl(url)` instead of adding `url_launcher` or rendering raw `https://` URLs in body text.

## Known pitfalls

- `google_fonts` v9 fails with `dmSansTextTheme` due to `material_ui` type mismatch — apply `GoogleFonts.dmSans(textStyle: ...)` per style with `appFontFallback`.
- `google_fonts/NotoSansKR-critical[wght].ttf` is a character subset; skipping `tool/subset_korean_font.py` after adding new Korean copy causes missing-glyph fallback on first web paint.
- Normalize `PostModel.language` with `.toLowerCase().startsWith('en') ? 'en' : 'ko'` before comparing to `LocalizationService.locale.languageCode` so region-tagged codes (`en-US`, `ko-KR`) do not trigger false mismatch banners.

<!-- /bmad:context -->
