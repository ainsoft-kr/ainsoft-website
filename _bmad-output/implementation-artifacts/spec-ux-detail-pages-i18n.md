---
title: 'Goal 2: Redesign 5 Detail Pages (Products, AI Services, Use Cases, About, Blog) with KO/EN i18n'
type: 'feature'
created: '2026-11-29'
status: 'done'
baseline_commit: '9be365f9e143e40a992975737f1de95f5ce53c6e'
route: 'dispatch'
review_loop_iteration: 0
context:
  - '{project-root}/_bmad-output/planning-artifacts/ux-designs/ux-homepage-2026-10-25/DESIGN.md'
  - '{project-root}/_bmad-output/planning-artifacts/ux-designs/ux-homepage-2026-10-25/EXPERIENCE.md'
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Problem:** While the AppShell, Home, and Contact pages now follow the finalized `DESIGN.md`/`EXPERIENCE.md` spines with KO/EN support, the 5 detail pages (`Products`, `Services`, `Solutions`, `About`, `Posts`) still render legacy 3-column card repetition, fake metric cards, plain-text GitHub URLs, developer-facing error strings (`manifest.json`), and Korean-only copy.

**Approach:** Rebuild all 5 detail pages (`products`, `services`, `solutions`, `about`, `posts` + `post_detail`) to match `DESIGN.md` and `EXPERIENCE.md` with full KO/EN transcreation, decision-maker-top / developer-bottom layering, a zero-dependency web external link opener for GitHub repositories, user-friendly blog empty/error/language-fallback states, and removal of now-unused legacy corporate card components.

## Boundaries & Constraints

**Always:**
- Preserve all existing routes (`/products`, `/services`, `/solutions`, `/about`, `/posts`, `/posts/:slug`) and `assets/posts/manifest.json` backwards compatibility (`PostModel.language` defaults to `'ko'` when omitted in JSON).
- Follow `DESIGN.md`: flat `cream` (`#F7F2EA`) / `surface` (`#FFFFFF`) / `ink` (`#0F2A2B`) surfaces, zero box shadows, zero pill chips, zero fake metric cards, `#C86E42` accent color reserved exclusively for primary `도입 문의 / Contact` CTAs.
- Separate audience depth on `/products` and `/services`: plain decision-maker copy at top, dark (`#0F2A2B`) "개발자를 위한 기술 정보 / For Developers" section at bottom with smooth anchor scroll and clickable GitHub links (zero plain-text URLs in body copy).
- Implement external link opening via conditional export (`dart:js_interop` `window.open(..., '_blank', 'noopener,noreferrer')` on web, no-op stub on VM/test) without adding any package to `pubspec.yaml`.
- Keep `lib/modules/home/widgets/corporate_responsive.dart` (still used by Home and Contact).
- Regenerate `google_fonts/NotoSansKR-critical[wght].ttf` via `tool/subset_korean_font.py` if new Hangul glyphs are added in `lib/`.

**Never:**
- Modify Goal 1 pages (`home_page.dart`, `contact_page.dart`, `app_shell_*`) or `pubspec.yaml`.
- Expose developer error strings (`manifest.json`, `assets/posts`) in `PostsPage` or `PostDetailPage`.
- Hide Korean-only blog posts when viewing in English mode (show all posts with `KR`/`EN` language badges and a detail-page fallback notice when UI locale differs from post language).

## I/O & Edge-Case Matrix

| Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----------|--------------|---------------------------|----------------|
| Products / Services anchor scroll | Tap `개발자 기술 정보 바로 보기 →` / `Jump to Technical Specs →` | Smoothly scrolls to dark bottom developer section | No-op safely if key has no currentContext |
| GitHub repo button tap | Tap any repo link in Products or Services developer section | Invokes `openExternalUrl(url)` with exact `https://github.com/...` URL (new tab on web) | Safe no-op on non-web/test environments |
| Posts list in EN mode | `manifest.json` contains KO posts (no `language` key) while UI is `en` | All posts remain visible with `KR` badge; page header and pagination render in English | Missing `language` key defaults to `'ko'` |
| Post detail language mismatch | Open `ko` post in `en` mode | Renders localized back link + `"This post is written in Korean."` banner above markdown | Missing slug shows localized not-found message + back-to-blog button |
| Posts load failure / empty | `PostService.fetchPosts()` throws or returns `[]` | Shows user-friendly localized message (no `manifest.json`/`assets/posts` text) + retry button on error | Retry re-triggers fetch cleanly |

</frozen-after-approval>

## Code Map

- `lib/core/infrastructure/links/external_link_opener.dart`, `external_link_opener_stub.dart`, `external_link_opener_web.dart` (new) -- Zero-dependency conditional-export helper (`openExternalUrl(String url)`) following `app_loading_indicator.dart` `dart:js_interop` pattern (`window.open(url, '_blank', 'noopener,noreferrer')`), plus optional test override callback.
- `lib/modules/products/` (`views/products_page.dart`, `views/widgets/products_sections.dart`, `data/products_content.dart`, `controllers/products_view_model.dart`) -- Rebuild into 5 sections: Hero (CTA + dev-section anchor), 2 equal-weight product cards (`AISOpsFlow`, `Ainsoft RAG`), 3 adoption modes list, dark Developer section with specs + 4 clickable GitHub link buttons, closing CTA on `surface`.
- `lib/modules/services/` (`views/services_page.dart`, `views/widgets/services_sections.dart`, `data/services_content.dart`, `controllers/services_view_model.dart`) -- Compress 9 sections / 15 cards into 5 sections: Hero (CTA + dev-section anchor), 3 core deliverable cards (문서·도면 이해 AI, 현장 안전·공정 시각지능, 사내 온프레미스 LLM), concise extended consultation list, dark Developer section (InternVL + Ollama/vLLM/BitNet/llama.cpp + 4 clickable GitHub link buttons), closing CTA on `surface`.
- `lib/modules/solutions/` (`views/solutions_page.dart`, `views/widgets/solutions_sections.dart`, `data/solutions_content.dart`, `controllers/solutions_view_model.dart`) -- Consolidate 4 redundant card sections into Hero + 6 Before/After scenes (4 product, 2 AI services) + 3 role changes + closing CTA on `surface` (no developer section).
- `lib/modules/about/` (`views/about_page.dart`, `views/widgets/about_sections.dart`, `data/about_content.dart`, `controllers/about_view_model.dart`) -- Rebuild into Hero + 3 ways of working + Founder profile (`AssetsManager.founderPortraitPath`, KO/EN bio, projects, education, no pill tags, no fake snapshot metrics) + closing CTA on `surface`.
- `lib/modules/posts/` (`data/models/post_model.dart`, `views/posts_page.dart`, `views/widgets/posts_list_view.dart`, `views/widgets/post_list_tile.dart`, `views/post_detail_page.dart`) -- Add `PostModel.language` (default `'ko'`), apply flat `DESIGN.md` styling, KO/EN header/pagination/empty/error + retry state, `KR`/`EN` badge on cards, and language-mismatch notice on `PostDetailPage`. Accept optional `PostService? service` on `PostsPage` and `PostDetailPage` for testability.
- `lib/modules/home/widgets/corporate_page_components.dart` & `lib/modules/home/models/corporate_content_models.dart` -- Delete once all 4 modules migrate off them (zero remaining callers).
- `test/detail_pages_test.dart` (new) -- Widget tests covering all 5 pages in KO & EN, anchor scrolls, GitHub external link invocations, Posts language badge / mismatch banner / empty & error retry states.

## Tasks & Acceptance

**Execution:**
- [x] `lib/core/infrastructure/links/external_link_opener.dart`, `external_link_opener_stub.dart`, `external_link_opener_web.dart` -- Create zero-dependency conditional-export external link opener with test hook -- Enables clickable new-tab GitHub links on Flutter Web without adding packages.
- [x] `lib/modules/products/*` -- Redesign Products page with KO/EN copy, anchor scroll to dark developer section, and 4 clickable GitHub repo buttons -- Replaces 8 repetitive sections and plain-text URLs.
- [x] `lib/modules/services/*` -- Redesign AI Services page into 3 core offerings + extended list + dark developer section with 4 clickable GitHub repo buttons in KO/EN -- Eliminates 15-card clutter and plain-text URLs.
- [x] `lib/modules/solutions/*` -- Redesign Use Cases page into 6 Before/After scenes + 3 role changes in KO/EN -- Consolidates 4 redundant sections into concrete outcomes.
- [x] `lib/modules/about/*` -- Redesign About page into 3 ways of working + Founder profile (`AssetsManager.founderPortraitPath`) in KO/EN without fake metrics or pill tags -- Aligns visual language and bilingual support.
- [x] `lib/modules/posts/*` -- Add `PostModel.language` (default `'ko'`), restyle `PostsPage`/`PostListTile`/`PostDetailPage` to flat `DESIGN.md`, add `KR`/`EN` badges, mismatch banner, and user-friendly empty/error+retry states -- Removes developer error strings and supports bilingual browsing.
- [x] `lib/modules/home/widgets/corporate_page_components.dart`, `lib/modules/home/models/corporate_content_models.dart` -- Delete unused legacy components/models -- Keeps codebase clean after full migration.
- [x] `test/detail_pages_test.dart` & `google_fonts/NotoSansKR-critical[wght].ttf` -- Add widget tests covering all I/O matrix rows and regenerate Hangul font subset via `tool/subset_korean_font.py` -- Verifies behavior and prevents missing-glyph tofu.

**Acceptance Criteria:**
- Given `/products` or `/services` in KO or EN, when tapping the hero developer-section link, then the page smoothly scrolls to the dark developer section, and tapping any GitHub button invokes `openExternalUrl` with the exact repository URL (no raw `https://` strings in visible body copy).
- Given `/solutions`, when viewing in KO or EN, then 6 Before/After scenes (4 product, 2 AI services) and 3 role changes render without fake metric cards.
- Given `/about`, when viewing in KO or EN, then 3 ways of working and the founder profile with portrait render cleanly without snapshot metric cards or pill tags.
- Given `/posts` and `/posts/:slug` in EN mode with Korean posts, then all posts remain visible with `KR` badges, opening a Korean post displays the Korean-language notice above the markdown, and empty/error states never mention `manifest.json` or `assets/posts`.
- Given the full repository, when running `flutter analyze`, `flutter test`, and `flutter build web --no-pub`, then all succeed with zero issues and `corporate_page_components.dart` is removed.

## Implementation Notes

## Spec Change Log

## Review Triage Log

- BH-1 (`app_shell_layout.dart:49-52`): `medium` (`patch`) — Confirmed: `_isFullBleedRoute` only matches `/`, `/home`, `/contact`, leaving a 20/28px cream gap above the dark footer on all 5 newly redesigned full-bleed detail pages.
- BH-2 / ECH-1 / VG-Other (`post_detail_page.dart:65-67`): `medium` (`patch`) — Confirmed: `showMismatchBanner` checks exact equality instead of normalizing regional tags (`en-US` -> `'en'`, `ko-KR` -> `'ko'`).
- BH-3 / ECH-3 / ECH-4 (`post_detail_page.dart:22-38`, `posts_page.dart:19-27`): `low` (`patch`) — Confirmed: `_service` is `late final`, ignoring `widget.service` updates in `didUpdateWidget` (trivial 3-line fix).
- BH-4 (`post_detail_page.dart:60-62`): `low` (rejected) — Pre-existing not-found fallback; distinguishing transient vs 404 errors adds exception-branching complexity beyond a direct fix.
- BH-5 (`post_detail_page.dart` `SmoothMarkdown`): `low` (rejected) — `lightTheme` already provides `appFontFallback` via theme text styles.
- BH-6 / ECH-2 (`editorial_primitives.dart:332-354`): `low` (`patch`) — Confirmed: outer hero guard checks `secondaryLabel != null` without checking `onSecondaryTap != null` (1-line fix).
- BH-7 (`posts_list_view.dart`): `low` (rejected) — Pre-existing `GridView.builder` `mainAxisExtent` layout pattern.
- BH-8 / ECH-6 (`solutions_sections.dart:69-86`): `low` (`patch`) — Confirmed: hardcoded `.sublist(3, 6)` / `.sublist(4, 6)` can be replaced cleanly with a dynamic chunk loop.
- BH-9 / ECH-5 (`external_link_opener.dart:10-17`): `medium` (`patch`) — Confirmed: `openExternalUrl` should validate `http`/`https` scheme before delegating to `window.open`.
- BH-10 (`editorial_primitives.dart`): `medium` (`patch`) — Confirmed: `EditorialLinkArrow` and `EditorialRepoLinkButton` set conflicting `link: true, button: true` semantics simultaneously (use `link: true` only).
- BH-11 (`EditorialColors.accent` contrast): `false` (rejected) — `#FFFFFF` on `#C86E42` is the intentional brand token specified verbatim in `DESIGN.md`.
- BH-12 (`about_sections.dart` `Image.asset`): `low` (rejected) — Static bundled asset declared in `pubspec.yaml`; adding placeholder UI is unnecessary complexity.
- BH-13 (leaf widgets reading `LocalizationService`): `false` (rejected) — Parent pages call `Localizations.maybeLocaleOf(context)` and `App` rebuilds via `AnimatedBuilder(animation: localeVM)` on every locale switch.
- VG-1 (`test/detail_pages_test.dart:439-496`): `medium` (`patch`) — Pre-verified: add assertions for matching-language hiding mismatch banner and KO UI / EN post rendering `'이 글은 영어로 작성되었습니다.'`.
- VG-2 (`test/detail_pages_test.dart:101-124`): `medium` (`patch`) — Pre-verified: add unit test assertions for `PostModel.copyWith` preserving and overriding `language`/`languageBadge`.
- VG-3 (`test/detail_pages_test.dart`): `medium` (`patch`) — Pre-verified: add widget test for `PostsListView` hiding pagination on 1 post and rendering interactive localized KO/EN pagination on 10 posts.

## Verification

**Commands:**
- `flutter analyze` -- expected: `No issues found!`
- `flutter test` -- expected: all unit and widget tests pass with exit code 0
- `flutter build web --no-pub` -- expected: web bundle compiles cleanly with exit code 0
