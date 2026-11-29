---
title: 'KO/EN i18n, AppShell Navigation, Home & Contact UX Redesign'
type: 'feature'
created: '2026-11-29'
status: 'done'
baseline_commit: '87c8e884895dccadc4dea7ff2c8cfb6fc2e57b77'
route: 'dispatch'
review_loop_iteration: 0
context:
  - '{project-root}/_bmad-output/planning-artifacts/ux-designs/ux-homepage-2026-10-25/DESIGN.md'
  - '{project-root}/_bmad-output/planning-artifacts/ux-designs/ux-homepage-2026-10-25/EXPERIENCE.md'
---

<frozen-after-approval reason="human-owned intent — do not modify unless human renegotiates">

## Intent

**Problem:** The live Flutter website repeats the same abstract copy across 6 Home sections, mixes technical jargon into decision-maker views, buries the Contact form below 3 redundant card sections, duplicates mobile navigation (top header + incomplete bottom bar), and ships unused EN/AR template localization with no Korean or UI language switcher.

**Approach:** Implement Goal 1 of the finalized `DESIGN.md` and `EXPERIENCE.md` spines: replace EN/AR localization with Korean (`ko`) and English (`en`) plus a live header `KO | EN` toggle, restructure the AppShell header/footer and remove the mobile bottom tab bar, redesign `HomePage` into the 6-section flow with concrete Before/After scenes, and elevate `ContactPage` so the inquiry form and direct contact info appear immediately above the fold.

## Boundaries & Constraints

**Always:**
- Preserve all existing routes (`/`, `/home`, `/about`, `/products`, `/solutions`, `/services`, `/posts`, `/posts/:slug`, `/contact`) and `RouteManager.offAll` navigation.
- Preserve `ContactService` HTTP POST JSON contract: `ContactInquiry.type` wire payload must send canonical server values (`도입 상담`, `PoC / Demo`, `Partnership`, `기타`) regardless of active UI language, and keep the hidden `website` honeypot field empty.
- Preserve current route and scroll position when switching between `ko` and `en`.
- Restrict accent color `#C86E42` exclusively to primary Contact CTA buttons; remove box shadows, pill chips, and fake metric cards from redesigned surfaces.
- Keep `lib/modules/home/widgets/corporate_page_components.dart` and `corporate_responsive.dart` intact so untouched Goal 2 pages (`about`, `products`, `solutions`, `services`, `posts`) continue compiling and rendering cleanly.
- Regenerate `google_fonts/NotoSansKR-critical[wght].ttf` via `tool/subset_korean_font.py` if new Hangul glyphs are introduced in `lib/`.

**Never:**
- Modify Goal 2 detail pages (`about`, `products`, `solutions`, `services`, `posts`) beyond keeping them compiling.
- Add external packages to `pubspec.yaml` (use existing `flutter_localizations`, `intl`, `shared_preferences`, `google_fonts`, `responsive_framework`).
- Expose literal URLs or developer-only error strings in user-facing copy.

## I/O & Edge-Case Matrix

| Scenario | Input / State | Expected Output / Behavior | Error Handling |
|----------|--------------|---------------------------|----------------|
| Initial locale (saved) | `PreferencesStorage.languageCode == 'en'` | Boots in English (`Locale('en')`) | Invalid saved code falls back to `'ko'` |
| Initial locale (first visit) | No saved code, browser locale `en-US` vs `ko-KR` | `ko*` → `'ko'`; non-`ko` → `'en'` | Unsupported platform locale defaults to `'ko'` |
| Live language switch | Tap `KO` or `EN` in header on `/contact` scrolled mid-page | UI text updates immediately to target language; route and scroll offset stay unchanged; saved to storage | Date formatting init failure falls back gracefully without blocking UI update |
| Contact submit (EN mode) | User selects `'PoC / Demo'` or `'Adoption Inquiry'` in EN and submits valid form | POSTs canonical server `type` (`'도입 상담'`, `'PoC / Demo'`, `'Partnership'`, `'기타'`) and shows localized success view + 1-business-day reply notice | Network/email/server errors render localized message plus direct email (`admin@ain.ai.kr`) fallback |
| Home anchor scroll | Tap `어떻게 동작하나요 →` / `See how it works →` in Hero | Smoothly scrolls to Home section 3 (5-step flow) | No-op safely if target key has no currentContext |

</frozen-after-approval>

## Code Map

- `lib/modules/locale/data/services/localization_service.dart` -- Static `LocalizationService`; replace `ar` with `ko`, set `fallbackLocale = Locale('ko')`, resolve saved → platform (`ko` vs `en`) → `'ko'`, expose `isKorean` and `tr(key)` / `pick(ko:, en:)` helper.
- `lib/modules/locale/controllers/localization_view_model.dart` -- `LocalizationViewModel`; update `supportedLanguages` to `한국어 (ko, KR)` and `English (en, US)`, keep `selectLanguage` notifying listeners for `App`'s `AnimatedBuilder`.
- `lib/modules/locale/data/lang/lang_ko.dart` (new), `lang_en.dart`, `lang.dart`, `keys.dart` -- Replace unused `ar` template maps with clean `ko`/`en` maps (or delete `lang_ar.dart`).
- `lib/shared/modules/app_shell/app_shell_layout.dart` -- Remove `AppShellBottomNavBar` from `Scaffold.bottomNavigationBar`; replace gradient background with flat `{colors.cream}` (`#F7F2EA`) per `DESIGN.md`.
- `lib/shared/modules/app_shell/app_shell_bottom_nav_bar.dart` -- Delete unused mobile bottom nav bar.
- `lib/shared/modules/app_shell/widgets/app_shell_header.dart` & `contact_button.dart` -- Single-row flat header (`maxWidth: 1120`, bottom 1px line, no shadow): `BrandMark` (Home) + 5 nav links (`제품/Products`, `AI 구축/AI Services`, `적용 사례/Use Cases`, `기술 블로그/Blog`, `회사 소개/About`) + `KO | EN` toggle + accent `도입 문의/Contact` CTA. Mobile/Tablet (`<1024px`): single row with `BrandMark` + compact CTA + menu button opening all 5 links + Home + `KO | EN`.
- `lib/shared/modules/app_shell/widgets/app_shell_footer.dart` -- Localize brand copy, 5 nav links matching header order, contact info (`admin@ain.ai.kr`, `+82 10-2146-0818`, Naju address), and business registration number.
- `lib/modules/home/views/home_page.dart` -- Rebuild into 6 flat alternating `cream`/`surface` sections per `DESIGN.md`/`EXPERIENCE.md`: (1) Minimal Hero with CTA + scroll-to-flow link, (2) 2 equal-weight `offer-card`s (Products + AI Services), (3) 5-step static flow (`감지→근거→승인(human dark)→실행→보고`) + link to `/products`, (4) 3 Before/After `scenario-item`s (Product, AI Service, Combined), (5) 3 adoption-assurance lines, (6) Closing CTA on `surface`.
- `lib/modules/contact/views/contact_page.dart`, `views/widgets/contact_form_section.dart`, `views/widgets/contact_sections.dart`, `data/contact_content.dart` -- Remove 3 pre-form card sections; render compact page header + immediate 2-column (desktop) / stacked (mobile) layout with localized `ContactFormSection` on left and direct contact panel (email, phone, "1영업일 이내 회신" / "Reply within 1 business day", 3-item checklist) on right. Map localized inquiry labels back to canonical server `inquiryTypes`.
- `test/modules/locale/*`, `test/modules/contact/contact_service_test.dart`, `test/widget_test.dart` -- Update locale tests for `ko`/`en`, add widget tests for header nav/lang toggle, Home 6-section flow, and Contact above-the-fold form & canonical payload mapping.

## Tasks & Acceptance

**Execution:**
- [x] `lib/modules/locale/data/services/localization_service.dart`, `lib/modules/locale/controllers/localization_view_model.dart`, `lib/modules/locale/data/lang/*` -- Migrate locale support from EN/AR to KO/EN (`ko` default, platform detection, `pick(ko:, en:)` helper) and remove `lang_ar.dart` -- Enables clean bilingual state across all pages.
- [x] `lib/shared/modules/app_shell/app_shell_layout.dart`, `lib/shared/modules/app_shell/app_shell_bottom_nav_bar.dart`, `lib/shared/modules/app_shell/widgets/app_shell_header.dart`, `contact_button.dart`, `app_shell_footer.dart` -- Apply flat `DESIGN.md` shell styling, reorder/localize 5 nav items + `KO | EN` toggle + single accent CTA, unify mobile header, and delete `app_shell_bottom_nav_bar.dart` -- Fixes IA order, mobile nav duplication, and language switching.
- [x] `lib/modules/home/views/home_page.dart` -- Rebuild Home into the 6-section `DESIGN.md`/`EXPERIENCE.md` structure with full KO/EN transcreated copy, 5-step flow with smooth anchor scroll, and 3 Before/After scenes -- Eliminates repetition, fake metrics, and abstract copy.
- [x] `lib/modules/contact/views/contact_page.dart`, `views/widgets/contact_form_section.dart`, `views/widgets/contact_sections.dart`, `data/contact_content.dart` -- Elevate localized form + direct contact panel above the fold, map localized inquiry type labels to canonical server values, and include email fallback on submit error -- Removes 3-section barrier before the form.
- [x] `test/modules/locale/localization_service_test.dart`, `test/modules/locale/localization_view_model_test.dart`, `test/widget_test.dart` -- Update locale unit tests for KO/EN and add widget tests covering I/O matrix (language switching without route/scroll reset, mobile nav without bottom bar, Home anchor & sections, Contact form canonical payload) -- Verifies all edge cases automatically.
- [x] `google_fonts/NotoSansKR-critical[wght].ttf` -- Run `tool/subset_korean_font.py` if any new Hangul characters were added in `lib/` -- Prevents missing-glyph tofu on Flutter Web first paint.

**Acceptance Criteria:**
- Given a desktop viewport (`>=1024px`), when visiting `/`, then the header displays Logo + 5 links (`제품`, `AI 구축`, `적용 사례`, `기술 블로그`, `회사 소개`) + `KO | EN` + accent `도입 문의` button with no `Home` link and no box shadows.
- Given a mobile viewport (`<600px`), when visiting any route, then no bottom navigation bar is rendered and the top header provides Logo, compact CTA, and a menu containing Home, all 5 pages, and language toggle.
- Given any page in Korean, when tapping `EN` in the header, then shell, Home, and Contact copy immediately switch to natural English while keeping the current route and scroll offset, and reloading preserves `en`.
- Given `/`, when scanning from top to bottom, then exactly 6 sections appear (Hero, 2 equal offer cards, 5-step flow with highlighted human approval step, 3 Before/After scenes, 3 adoption assurances, closing CTA) with zero metric-question cards and zero pill trust chips.
- Given `/contact`, when the page loads in either `ko` or `en`, then the inquiry form and direct contact info (`admin@ain.ai.kr`, `+82 10-2146-0818`, 1-business-day reply notice) are visible at the top without scrolling past overview cards, and submitting sends canonical server `type` values.

## Implementation Notes

## Spec Change Log

## Review Triage Log

- BH-1 (`localization_view_model.dart:23-30`): `low` (rejected) — Pre-existing constructor persists initial locale; changing it requires adding non-persisting public API on `LocalizationService`, which is more than a direct correction for an unlikely everyday edge case.
- BH-2 (`localization_service.dart:51-53`): `medium` (`patch`) — Confirmed: catching storage read failure returns `'ko'` immediately instead of falling through to `resolveLanguageCode(savedCode: null, platformLanguageCode: ...)`.
- BH-3 / ECH-3 (`contact_form_section.dart:123-126`): `medium` (`patch`) — Confirmed: `FormFieldState` caches previous-language validation error strings after a live KO/EN switch until `validate()` runs again.
- BH-4 (`contact_form_section.dart:55-84`): `low` (rejected) — `ContactService.submit` already wraps exceptions into `ContactSubmitException`; editable fields during submission is a pre-existing minor behavior.
- BH-5 / ECH-2 (`app_shell_header.dart:188`): `medium` (`patch`) — Confirmed: tapping `BrandMark` inside the open mobile menu sheet does not pop `sheetContext`.
- BH-6 / ECH-1 (`app_shell_header.dart:163-182`): `medium` (`patch`) — Confirmed: `showModalBottomSheet` lacks `isScrollControlled: true` and `SingleChildScrollView`, risking vertical overflow on short/landscape viewports.
- BH-7 (`app_shell_header.dart` `_LanguageOption`): `low` (`patch`) — Confirmed: `KO` / `EN` touch padding (`2x1`) is tight; increasing padding is a direct 1-line fix.
- BH-8 (`home_page.dart` `_FlowStepCard`): `medium` (`patch`) — Confirmed: `Semantics(label: ...)` lacks `excludeSemantics: true`, causing duplicate screen-reader speech.
- BH-9 (`home_page.dart` `_OfferCard`): `false` (rejected) — Private `_OfferCard` is only invoked with 2-item const lists; no reachable `RangeError` or measurable layout defect on 2 static cards.
- BH-10 (`app_shell_footer.dart`, `contact_sections.dart`): `low` (rejected) — Adding `url_launcher` violates the no-new-packages constraint; duplicate contact strings have no runtime harm.
- BH-11 / ECH-4 (`contact_content.dart`, `contact_view_model.dart`): `low` (`patch`) — Confirmed: legacy `contactCards`, `channelCards`, `checklistMetrics`, and unused `privacyNotice` getter are dead code left by section removal (direct deletion).
- BH-12 (inline palette/textStyle helpers across 7 files): `low` (rejected) — Matches existing repo convention; extracting a shared design module adds new public surface beyond a direct correction.
- BH-13 (`lang_en.dart`): `low` (`patch`) — Confirmed: `lang_en.dart` still has `'App Name'` while `lang_ko.dart` has `'AINSOFT'` (1-line fix).
- VG-1 (`test/widget_test.dart:213-305`): `medium` (`patch`) — Pre-verified: Contact EN test taps already-selected default `'Adoption Inquiry'` instead of a non-default option (`'Other'` -> `'기타'`) and doesn't verify KO `'파트너십'`.
- VG-2 (`test/widget_test.dart:276-284`): `medium` (`patch`) — Pre-verified: Contact error fallback assertion matches static `admin@ain.ai.kr` elsewhere on the page instead of scoping to `ContactFormSection`.
- VG-3 (`test/widget_test.dart:129-133`): `medium` (`patch`) — Pre-verified: Home hero anchor-scroll test does not assert `controller.offset > 0`.
- VG-4 (`test/widget_test.dart:135-175`): `medium` (`patch`) — Pre-verified: Mobile bottom sheet live `KO | EN` label update is untested.

## Verification

**Commands:**
- `flutter analyze` -- expected: `No issues found!`
- `flutter test` -- expected: all unit and widget tests pass with exit code 0
- `flutter build web --no-pub` -- expected: web bundle compiles cleanly with exit code 0
