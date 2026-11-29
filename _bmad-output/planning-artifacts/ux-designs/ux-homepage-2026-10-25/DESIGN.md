---
name: AINSOFT Website
description: 기존 AINSOFT의 따뜻한 그라데이션·플로팅 라운드 카드 비주얼을 기반으로 하되, 모든 페이지 상단에 열린 에디토리얼 히어로를 통일 적용하는 기업 홈페이지 시각 기준 (한국어·영어 다국어 지원).
status: final
updated: 2026-11-29
sources:
  - _bmad-output/01-product-brief.md
colors:
  ink: '#0F2A2B'
  ink-2: '#224142'
  muted: '#536D6D'
  cream: '#F7F2EA'
  canvas-mid: '#EEE4D3'
  canvas-end: '#E5ECDD'
  sand: '#EFE6D8'
  surface: '#FFFFFF'
  surface-glass: 'rgba(255, 255, 255, 0.84)'
  accent: '#C86E42'
  on-ink: '#F7F2EA'
  on-ink-muted: '#BFD0C8'
  line: 'rgba(15, 42, 43, 0.08)'
  shadow: 'rgba(15, 42, 43, 0.08)'
  shadow-dark: 'rgba(15, 42, 43, 0.14)'
typography:
  hero:
    fontFamily: 'Noto Sans KR, DM Sans'
    fontSize: 'clamp(32px, 6vw, 56px)'
    fontWeight: 800
    lineHeight: 1.18
    letterSpacing: '-0.02em'
  section-title:
    fontFamily: 'Noto Sans KR, DM Sans'
    fontSize: 'clamp(26px, 3.6vw, 38px)'
    fontWeight: 800
    lineHeight: 1.25
  card-title:
    fontFamily: 'Noto Sans KR, DM Sans'
    fontSize: 22px
    fontWeight: 700
    lineHeight: 1.3
  lead:
    fontFamily: 'Noto Sans KR, DM Sans'
    fontSize: 'clamp(17px, 2vw, 20px)'
    fontWeight: 400
    lineHeight: 1.6
  body:
    fontFamily: 'Noto Sans KR, DM Sans'
    fontSize: 16px
    fontWeight: 400
    lineHeight: 1.6
  eyebrow:
    fontFamily: 'Noto Sans KR, DM Sans'
    fontSize: 13px
    fontWeight: 700
  product-name:
    fontFamily: 'Space Grotesk'
    fontSize: 18px
    fontWeight: 700
rounded:
  sm: 8px
  md: 10px
  lg: 20px
  xl: 24px
  section: 32px
spacing:
  gutter-mobile: 16px
  gutter-desktop: 32px
  section-mobile: 24px
  section-desktop: 32px
  hero-desktop: 96px
  card-padding: 28px
  grid-gap: 20px
  max-width: 1120px
components:
  page-hero:
    background: '{colors.ink}'
    text: '{colors.on-ink}'
    rounded: '{rounded.section}'
    shadow: '0 16px 30px {colors.shadow-dark}'
  header-bar:
    background: '{colors.surface-glass}'
    border: '1px solid {colors.line}'
    rounded: '{rounded.xl}'
    shadow: '0 12px 30px {colors.shadow}'
  footer-card:
    background: '{colors.ink}'
    text: '{colors.on-ink}'
    rounded: '{rounded.section}'
    shadow: '0 16px 32px {colors.shadow-dark}'
  section-container:
    background-light: '{colors.surface}'
    background-dark: '{colors.ink}'
    border: '1px solid {colors.line}'
    rounded: '{rounded.section}'
    shadow: '0 16px 30px {colors.shadow}'
  button-primary:
    background: '{colors.accent}'
    text: '#FFFFFF'
    rounded: '{rounded.md}'
    padding: '14px 22px'
  link-arrow:
    text: 'currentColor'
    underline: '2px solid currentColor'
  lang-toggle:
    background: 'transparent'
    border: '1px solid {colors.line}'
    active-text: '{colors.ink}'
    inactive-text: '{colors.muted}'
    rounded: '{rounded.sm}'
    padding: '6px 10px'
  offer-card:
    background: '{colors.ink}'
    text: '{colors.on-ink}'
    rounded: '{rounded.xl}'
    padding: '{spacing.card-padding}'
  flow-step:
    background: '{colors.surface}'
    border: '1px solid {colors.line}'
    rounded: '{rounded.lg}'
  flow-step-human:
    background: '{colors.ink}'
    text: '{colors.on-ink}'
    rounded: '{rounded.lg}'
  scenario-item:
    background: '{colors.cream}'
    borderTop: '3px solid {colors.ink}'
    rounded: '{rounded.lg}'
---

# AINSOFT Website — Design Spine

→ 공통 히어로 기준 이미지: [`imports/hero-reference-2026-11-29.png`](imports/hero-reference-2026-11-29.png). 이 문서와 시안이 다르면 이 문서를 따릅니다.

## Brand & Style

기존 AINSOFT의 **따뜻한 크림·세이지 그라데이션 배경과 둥근 플로팅 컨테이너 비주얼**을 유지하면서, 모든 페이지의 첫 화면(히어로)만 **열린 에디토리얼 스타일**로 통일합니다.

- **상단 히어로(전 페이지 공통):** 박스나 그림자 없이 열린 캔버스 위에 넉넉한 여백으로 분류 라벨 → 굵은 2줄 제목 → 한 문단 설명 → 강조색 버튼 + 밑줄 링크만 배치해 첫인상을 또렷하게 잡습니다.
- **본문 섹션·헤더·푸터(이전 디자인 계승):** 히어로 아래 본문 섹션, 상단 플로팅 헤더, 하단 다크 푸터는 이전 디자인의 둥근 모서리(`24~32px`)와 부드러운 깊이감(은은한 그림자·테두리)을 유지해 친숙하고 입체적인 기업 사이트 톤을 만듭니다.
- **내용·메뉴는 새 기준 유지:** 개편된 5개 한국어/영어 메뉴, `KO | EN` 다국어 전환, 모바일 하단 탭 바(홈·제품·AI 구축·적용 사례·블로그), 현장 중심 Before/After 카피는 그대로 유지합니다.

## Colors

- **캔버스 그라데이션:** `{colors.cream}`(`#F7F2EA`) → `{colors.canvas-mid}`(`#EEE4D3`) → `{colors.canvas-end}`(`#E5ECDD`) 대각선 그라데이션을 페이지 전체 배경으로 씁니다.
- `{colors.ink}`: 제목, 본문 강조, 어두운 섹션·카드·푸터 배경. 페이지의 기본 무게중심입니다.
- `{colors.surface}` / `{colors.surface-glass}`: 밝은 본문 섹션 컨테이너(흰색)와 상단 플로팅 헤더(반투명 흰색 84%)에 씁니다.
- `{colors.accent}`: **도입 문의 버튼 전용**입니다. 라벨, 배지, 배너 배경에는 쓰지 않습니다.
- `{colors.muted}` / `{colors.on-ink-muted}`: 보조 설명과 분류 라벨, 비활성 언어 토글에 씁니다.
- `{colors.sand}`: 흐름 그림의 담당 제품 태그나 블로그 언어 배지(`KR` / `EN`)에 씁니다.

## Typography

- **한국어(`ko`)**: 제목과 본문 모두 `Noto Sans KR`로 통일합니다. 줄바꿈은 단어 단위(`keep-all`)를 원칙으로 하며, Flutter 모바일 환경은 헤드라인에 명시적 줄바꿈을 둡니다.
- **영어(`en`)**: 제목과 본문은 `DM Sans`를 사용하며, 영문 헤드라인 `lineHeight: 1.12`, 본문 `lineHeight: 1.55`로 밀도를 맞춥니다.
- `Space Grotesk`는 **제품명(AISOpsFlow, Ainsoft RAG), 로고 워드마크, 숫자**에만 씁니다.
- 위계는 `{typography.hero}` → `{typography.section-title}` → `{typography.card-title}` → `{typography.body}` 네 단계만 씁니다.

## Layout & Spacing

- 본문 최대 너비는 `{spacing.max-width}`(`1120px`), 좌우 여백은 모바일 `{spacing.gutter-mobile}`(`16px`), 데스크톱 `{spacing.gutter-desktop}`(`32px`)입니다.
- **공통 페이지 히어로(`page-hero`):** 모든 메뉴 페이지(홈, 제품, AI 구축, 적용 사례, 기술 블로그, 회사 소개, 도입 문의)는 상단에 동일한 열린 에디토리얼 히어로(`imports/hero-reference-2026-11-29.png` 기준)를 배치합니다.
- **본문 섹션 컨테이너(`section-container`):** 히어로 아래 섹션들은 최대 너비 `1120px` 안에서 둥근 컨테이너(`borderRadius: 24~32px`)로 감싸고, 섹션 간 수직 간격(`24~32px`)을 둡니다. 밝은 흰색 섹션과 어두운 `#0F2A2B` 섹션을 자연스럽게 교차합니다.
- **헤더·푸터:** 상단은 좌우 여백이 있는 플로팅 둥근 바(`header-bar`), 하단은 좌우 여백과 둥근 모서리를 가진 다크 컨테이너(`footer-card`)로 감쌉니다.
- **다국어 길이 여유(Text Expansion):** 영문 라벨이 20~30% 길어져도 깨지지 않도록 고정 너비 대신 패딩과 유연한 래핑을 씁니다.

## Elevation & Depth

- **히어로:** 그림자 없음(완전한 오픈 캔버스).
- **헤더·본문 섹션 컨테이너·푸터:** 이전 디자인의 부드러운 깊이감(`blurRadius: 28~30`, `offset: (0, 12~16)`, `{colors.shadow}`/`{colors.shadow-dark}`)과 1px 테두리(`{colors.line}`)를 사용합니다.
- **내부 카드:** 섹션 컨테이너 안쪽의 카드에는 이중 그림자를 넣지 않고 배경 대비와 1px 테두리로만 구분합니다.

## Shapes

- 언어 토글 `{rounded.sm}`(`8px`), 버튼 `{rounded.md}`(`10px`), 내부 카드 `{rounded.lg}`~`{rounded.xl}`(`20~24px`), 플로팅 헤더 `{rounded.xl}`(`24px`, 모바일 `18px`), 본문 섹션 컨테이너·푸터 `{rounded.section}`(`32px`, 모바일 `24px`)를 사용합니다.
- 알약(pill) 모양 키워드 칩은 쓰지 않습니다.

## Components

- **page-hero (전 페이지 공통):** 투명 배경(캔버스 그라데이션 위)에 분류 라벨 → 굵은 2줄 제목 → 한 문단 리드 → `button-primary`(도입 문의) + 선택적 `link-arrow`(앵커/보조 이동). 모든 메뉴 페이지가 이 동일한 첫인상으로 시작합니다.
- **header-bar:** 이전 디자인의 반투명 흰색 플로팅 둥근 바(`borderRadius: 18/24`, 부드러운 그림자) 안에 로고 + 5개 메뉴 + `KO | EN` + `도입 문의` 버튼을 배치합니다. 모바일은 상단 1줄 헤더 + 바텀 시트 메뉴와 함께 하단 플로팅 탭 바(`홈 · 제품 · AI 구축 · 적용 사례 · 블로그`)를 제공합니다.
- **footer-card:** 이전 디자인의 둥근 다크 `#0F2A2B` 컨테이너(`borderRadius: 24/32`) 안에 브랜드·5개 메뉴 링크·연락처를 배치합니다.
- **section-container:** 히어로 아래의 각 섹션을 감싸는 둥근 흰색 또는 다크 `#0F2A2B` 컨테이너(`borderRadius: 24/32`, 부드러운 그림자).
- **button-primary:** 강조색(`#C86E42`) 배경에 흰 글자, `rounded.md`(`10px`). 페이지당 도입 문의 CTA에만 씁니다.
- **link-arrow:** 밑줄 텍스트 링크(`2px solid currentColor`).
- **lang-toggle:** `KO | EN` 토글. 현재 언어 `{colors.ink}` 볼드, 비활성 `{colors.muted}`.

## Do's and Don'ts

| Do | Don't |
|---|---|
| 모든 메뉴 페이지 상단에 열린 에디토리얼 히어로 통일 적용 | 페이지마다 히어로를 어두운 박스로 감싸거나 제각각 배치 |
| 히어로 아래 본문은 둥근 섹션 컨테이너와 부드러운 그림자로 입체감 부여 | 섹션 컨테이너 안에 또 그림자 있는 중첩 패널 배치 |
| 강조색(`#C86E42`)은 도입 문의 버튼에만 사용 | 배지, 라벨, 칩에 강조색 사용 |
| 새 KO/EN 카피·5개 메뉴·모바일 하단 탭 바·Before/After 장면 유지 | 이전 디자인의 동어반복 카피·가짜 지표 카드 복구 |
