import 'package:ainsoft_website/core/infrastructure/links/external_link_opener.dart';
import 'package:ainsoft_website/core/routing/route_manager.dart';
import 'package:ainsoft_website/modules/about/views/about_page.dart';
import 'package:ainsoft_website/modules/locale/controllers/localization_view_model.dart';
import 'package:ainsoft_website/modules/locale/data/services/localization_service.dart';
import 'package:ainsoft_website/modules/posts/data/models/post_model.dart';
import 'package:ainsoft_website/modules/posts/data/services/post_service.dart';
import 'package:ainsoft_website/modules/posts/views/post_detail_page.dart';
import 'package:ainsoft_website/modules/posts/views/posts_page.dart';
import 'package:ainsoft_website/modules/products/views/products_page.dart';
import 'package:ainsoft_website/modules/services/views/services_page.dart';
import 'package:ainsoft_website/modules/solutions/views/solutions_page.dart';
import 'package:ainsoft_website/shared/design/assets.dart';
import 'package:ainsoft_website/shared/design/editorial_primitives.dart';
import 'package:ainsoft_website/shared/modules/app_shell/app_shell_layout.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'helpers/modular_test_helper.dart';

class _FakePostService extends PostService {
  _FakePostService({
    required this.onFetchPosts,
    this.onFetchPostBySlug,
  });

  final Future<List<PostModel>> Function() onFetchPosts;
  final Future<PostModel> Function(String slug)? onFetchPostBySlug;

  @override
  Future<List<PostModel>> fetchPosts() => onFetchPosts();

  @override
  Future<PostModel> fetchPostBySlug(String slug) {
    final handler = onFetchPostBySlug;
    if (handler != null) return handler(slug);
    throw StateError('Post not found: $slug');
  }
}

Widget _buildShellApp({
  required LocalizationViewModel localeVM,
  required String currentRoute,
  required Widget child,
}) {
  return AnimatedBuilder(
    animation: localeVM,
    builder: (context, _) => MaterialApp(
      locale: localeVM.locale,
      supportedLocales: LocalizationService.supportedLocales,
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, appChild) => ResponsiveBreakpoints.builder(
        child: appChild ?? const SizedBox.shrink(),
        breakpoints: const [
          Breakpoint(start: 0, end: 599, name: MOBILE),
          Breakpoint(start: 600, end: 1023, name: TABLET),
          Breakpoint(start: 1024, end: 1439, name: DESKTOP),
          Breakpoint(start: 1440, end: double.infinity, name: 'WIDE'),
        ],
      ),
      home: AppShellLayout(currentRoute: currentRoute, child: child),
    ),
  );
}

void _expectNoRawHttpsText(WidgetTester tester) {
  final rawUrlFinder = find.byWidgetPredicate(
    (w) => w is Text && (w.data?.contains('https://') ?? false),
  );
  expect(rawUrlFinder, findsNothing);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  GoogleFonts.config.allowRuntimeFetching = false;

  late LocalizationViewModel localeVM;

  setUp(() async {
    localeVM = LocalizationViewModel();
    await localeVM.selectLanguageCode('ko');
    bindTestModule((c) {
      c.addInstance<LocalizationViewModel>(localeVM);
    });
    externalUrlOpenerOverride = null;
  });

  tearDown(() {
    externalUrlOpenerOverride = null;
    unbindTestModule();
    LocalizationService.changeLocale('ko');
  });

  test('PostModel.fromJson defaults language to ko and copyWith preserves or overrides it', () {
    final koDefault = PostModel.fromJson({
      'slug': 'sample-ko',
      'title': '샘플 글',
      'date': '2026-08-12',
      'category': 'Engineering',
      'excerpt': '요약',
      'markdownPath': 'assets/posts/sample-ko.md',
    });
    expect(koDefault.language, equals('ko'));
    expect(koDefault.languageBadge, equals('KR'));

    final enPost = PostModel.fromJson({
      'slug': 'sample-en',
      'title': 'Sample English Post',
      'date': '2026-08-12',
      'category': 'Engineering',
      'excerpt': 'Summary',
      'markdownPath': 'assets/posts/sample-en.md',
      'language': 'en',
    });
    expect(enPost.language, equals('en'));
    expect(enPost.languageBadge, equals('EN'));

    final preserved = enPost.copyWith(markdown: '# Body');
    expect(preserved.language, equals('en'));
    expect(preserved.markdown, equals('# Body'));

    final overridden = enPost.copyWith(language: 'ko');
    expect(overridden.language, equals('ko'));
    expect(overridden.languageBadge, equals('KR'));
  });

  test('openExternalUrl allows http/https and ignores unsafe schemes', () {
    final opened = <String>[];
    externalUrlOpenerOverride = opened.add;

    openExternalUrl('https://github.com/ainsoft-kr/aisopsflow-plugin-sdk');
    openExternalUrl('http://example.com/docs');
    openExternalUrl('javascript:alert(1)');
    openExternalUrl('data:text/html,hi');
    openExternalUrl('   ');

    expect(
      opened,
      equals([
        'https://github.com/ainsoft-kr/aisopsflow-plugin-sdk',
        'http://example.com/docs',
      ]),
    );
  });

  testWidgets(
    'ProductsPage renders KO/EN, scrolls to developer section, and opens 4 GitHub repos',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final openedUrls = <String>[];
      externalUrlOpenerOverride = openedUrls.add;

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.productsRoute,
          child: const ProductsPage(),
        ),
      );
      await tester.pumpAndSettle();

      // Korean content & no raw URLs
      expect(find.text('운영 자동화와 지식검색을\n바로 도입하는 제품'), findsOneWidget);
      expect(find.text('AISOpsFlow'), findsWidgets);
      expect(find.text('Ainsoft RAG'), findsWidgets);
      expect(find.text('팀 상황에 맞는 3가지 도입 방식'), findsOneWidget);
      expect(find.text('개발자를 위한 기술 정보'), findsOneWidget);
      _expectNoRawHttpsText(tester);

      // Anchor scroll moves scroll offset down
      final scrollable = tester.widget<SingleChildScrollView>(
        find.byWidgetPredicate(
          (w) => w is SingleChildScrollView && w.scrollDirection == Axis.vertical,
        ),
      );
      expect(scrollable.controller!.offset, equals(0));
      await tester.tap(find.text('개발자 기술 정보 바로 보기 →'));
      await tester.pumpAndSettle();
      expect(scrollable.controller!.offset, greaterThan(0));

      // Tap all 4 GitHub repo buttons
      const expectedRepos = <String, String>{
        'aisopsflow-plugin-sdk':
            'https://github.com/ainsoft-kr/aisopsflow-plugin-sdk',
        'aisopsflow-plugin-catalog':
            'https://github.com/ainsoft-kr/aisopsflow-plugin-catalog',
        'ainsoft-rag-spring-boot-autoconfigure':
            'https://github.com/ainsoft-kr/ainsoft-rag-spring-boot-autoconfigure',
        'ainsoft-rag-spring-boot-starter':
            'https://github.com/ainsoft-kr/ainsoft-rag-spring-boot-starter',
      };

      for (final entry in expectedRepos.entries) {
        final button = find.text(entry.key);
        await tester.ensureVisible(button);
        await tester.tap(button);
        await tester.pump();
      }
      expect(openedUrls, equals(expectedRepos.values.toList()));

      // Switch to EN and verify transcreated copy
      await localeVM.selectLanguageCode('en');
      await tester.pumpAndSettle();
      expect(
        find.text(
          'Ready-to-deploy products for ops automation and knowledge search',
        ),
        findsOneWidget,
      );
      expect(find.text('Jump to Technical Specs →'), findsOneWidget);
      expect(find.text('For Developers'), findsOneWidget);
      _expectNoRawHttpsText(tester);
    },
  );

  testWidgets(
    'ServicesPage renders 3 core offerings, scrolls to developer section, and opens 4 GitHub repos',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final openedUrls = <String>[];
      externalUrlOpenerOverride = openedUrls.add;

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.servicesRoute,
          child: const ServicesPage(),
        ),
      );
      await tester.pumpAndSettle();

      // 3 core deliverables & extended consultation list
      expect(find.text('문서·도면 이해 AI'), findsOneWidget);
      expect(find.text('현장 안전·공정 시각지능'), findsOneWidget);
      expect(find.text('사내 온프레미스 LLM'), findsOneWidget);
      expect(find.text('확장 상담 가능 영역'), findsOneWidget);
      expect(find.text('개발자를 위한 기술 정보'), findsOneWidget);
      _expectNoRawHttpsText(tester);

      // Anchor scroll to dark developer section
      final scrollable = tester.widget<SingleChildScrollView>(
        find.byWidgetPredicate(
          (w) => w is SingleChildScrollView && w.scrollDirection == Axis.vertical,
        ),
      );
      expect(scrollable.controller!.offset, equals(0));
      await tester.tap(find.text('개발자 기술 정보 바로 보기 →'));
      await tester.pumpAndSettle();
      expect(scrollable.controller!.offset, greaterThan(0));

      // Tap all 4 GitHub repo buttons
      const expectedRepos = <String, String>{
        'ollama/ollama': 'https://github.com/ollama/ollama',
        'vllm-project/vllm': 'https://github.com/vllm-project/vllm',
        'microsoft/BitNet': 'https://github.com/microsoft/BitNet',
        'ggml-org/llama.cpp': 'https://github.com/ggml-org/llama.cpp',
      };

      for (final entry in expectedRepos.entries) {
        final button = find.text(entry.key);
        await tester.ensureVisible(button);
        await tester.tap(button);
        await tester.pump();
      }
      expect(openedUrls, equals(expectedRepos.values.toList()));

      // Switch to EN
      await localeVM.selectLanguageCode('en');
      await tester.pumpAndSettle();
      expect(find.text('Document & Drawing AI'), findsOneWidget);
      expect(find.text('Safety & Process Vision AI'), findsOneWidget);
      expect(find.text('On-Premises Enterprise LLM'), findsOneWidget);
      expect(find.text('Jump to Technical Specs →'), findsOneWidget);
      _expectNoRawHttpsText(tester);
    },
  );

  testWidgets(
    'SolutionsPage renders 6 Before/After scenes and 3 role changes in KO & EN',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.solutionsRoute,
          child: const SolutionsPage(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(EditorialScenarioCard), findsNWidgets(6));
      expect(find.text('담당자별로 달라지는 일'), findsOneWidget);
      expect(find.text('운영 담당자'), findsOneWidget);
      expect(find.text('헬프데스크 담당자'), findsOneWidget);
      expect(find.text('보안·컴플라이언스 담당자'), findsOneWidget);
      expect(find.text('개발자를 위한 기술 정보'), findsNothing);

      await localeVM.selectLanguageCode('en');
      await tester.pumpAndSettle();
      expect(find.byType(EditorialScenarioCard), findsNWidgets(6));
      expect(find.text('What changes by role'), findsOneWidget);
      expect(find.text('Operations Lead'), findsOneWidget);
      expect(find.text('Service Desk Specialist'), findsOneWidget);
      expect(find.text('Security & Compliance Lead'), findsOneWidget);
    },
  );

  testWidgets(
    'AboutPage renders 3 ways of working and founder portrait without fake metrics or pill tags',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.aboutRoute,
          child: const AboutPage(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('일하는 방식'), findsOneWidget);
      expect(find.text('현장의 흐름부터 정리합니다'), findsOneWidget);
      expect(find.text('보안 경계와 기존 도구를 존중합니다'), findsOneWidget);
      expect(find.text('작게 검증하고 안전하게 확장합니다'), findsOneWidget);
      expect(find.text('박영규'), findsOneWidget);

      // Founder portrait asset is present
      final portraitFinder = find.byWidgetPredicate(
        (w) =>
            w is Image &&
            w.image is AssetImage &&
            (w.image as AssetImage).assetName ==
                AssetsManager.founderPortraitPath,
      );
      expect(portraitFinder, findsOneWidget);

      // Legacy fake snapshot metrics and pill tags are gone
      expect(find.text('Product DNA'), findsNothing);
      expect(find.text('Low-code / No-code'), findsNothing);

      await localeVM.selectLanguageCode('en');
      await tester.pumpAndSettle();
      expect(find.text('How we work'), findsOneWidget);
      expect(find.text('Youngkyu Park'), findsOneWidget);
    },
  );

  testWidgets(
    'PostsPage in EN mode keeps KO posts visible with KR badges',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await localeVM.selectLanguageCode('en');

      final fakeService = _FakePostService(
        onFetchPosts: () async => [
          PostModel.fromJson({
            'slug': 'ko-post-1',
            'title': '엔지니어링 리더의 하루',
            'date': '2026-08-12',
            'category': 'Engineering',
            'excerpt': '운영 자동화 관점으로 정리한 기록입니다.',
            'markdownPath': 'assets/posts/ko-post-1.md',
          }),
        ],
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.postsRoute,
          child: PostsPage(service: fakeService),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Engineering notes from the field'), findsOneWidget);
      expect(find.text('엔지니어링 리더의 하루'), findsOneWidget);
      expect(find.text('KR'), findsOneWidget);
      expect(find.text('Read post →'), findsOneWidget);
    },
  );

  testWidgets(
    'PostsPage handles empty and error states without developer strings and retries cleanly',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      var attempts = 0;
      final fakeService = _FakePostService(
        onFetchPosts: () async {
          attempts++;
          if (attempts == 1) {
            throw Exception('manifest.json load error');
          }
          if (attempts == 2) {
            return const <PostModel>[];
          }
          return const [
            PostModel(
              slug: 'recovered-post',
              title: '복구된 기술 노트',
              date: '2026-08-15',
              category: 'Engineering',
              excerpt: '재시도 후 정상 표시됩니다.',
              markdownPath: 'assets/posts/recovered.md',
            ),
          ];
        },
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.postsRoute,
          child: PostsPage(service: fakeService),
        ),
      );
      await tester.pumpAndSettle();

      // Error state: friendly message + retry button, no developer strings
      expect(find.text('글 목록을 불러오지 못했습니다.'), findsOneWidget);
      expect(find.textContaining('manifest.json'), findsNothing);
      expect(find.textContaining('assets/posts'), findsNothing);
      expect(find.text('다시 시도'), findsOneWidget);

      // Retry -> empty state
      await tester.tap(find.text('다시 시도'));
      await tester.pumpAndSettle();

      expect(find.text('아직 등록된 글이 없습니다.'), findsOneWidget);
      expect(find.textContaining('manifest.json'), findsNothing);
      expect(find.textContaining('assets/posts'), findsNothing);

      // Verify EN empty state text
      await localeVM.selectLanguageCode('en');
      await tester.pumpAndSettle();
      expect(find.text('No posts published yet.'), findsOneWidget);
    },
  );

  testWidgets(
    'PostDetailPage shows Korean-language notice in EN mode and localized not-found state',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await localeVM.selectLanguageCode('en');

      final fakeService = _FakePostService(
        onFetchPosts: () async => const [],
        onFetchPostBySlug: (slug) async {
          if (slug == 'ko-post-1') {
            return const PostModel(
              slug: 'ko-post-1',
              title: '엔지니어링 리더의 하루',
              date: '2026-08-12',
              category: 'Engineering',
              excerpt: '운영 자동화 관점 정리',
              markdownPath: 'assets/posts/ko-post-1.md',
              language: 'ko',
              markdown: '# 본문 제목\n\n테스트 내용입니다.',
            );
          }
          throw StateError('Post not found: $slug');
        },
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: '${RouteManager.postsRoute}/ko-post-1',
          child: PostDetailPage(slug: 'ko-post-1', service: fakeService),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('← All posts'), findsOneWidget);
      expect(find.text('This post is written in Korean.'), findsOneWidget);
      expect(find.text('KR'), findsOneWidget);
      expect(find.text('엔지니어링 리더의 하루'), findsOneWidget);

      // Missing slug renders localized not-found message + back button
      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: '${RouteManager.postsRoute}/missing-slug',
          child: PostDetailPage(slug: 'missing-slug', service: fakeService),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Post not found.'), findsOneWidget);
      expect(find.text('Back to Blog'), findsOneWidget);
      expect(find.textContaining('manifest.json'), findsNothing);
      expect(find.textContaining('assets/posts'), findsNothing);
    },
  );

  testWidgets(
    'PostDetailPage hides mismatch banner on matching language and shows Korean notice for en-US post',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await localeVM.selectLanguageCode('ko');

      final fakeService = _FakePostService(
        onFetchPosts: () async => const [],
        onFetchPostBySlug: (slug) async {
          if (slug == 'ko-regional') {
            return const PostModel(
              slug: 'ko-regional',
              title: '한국어 글',
              date: '2026-08-12',
              category: 'Engineering',
              excerpt: '한국어 요약',
              markdownPath: 'assets/posts/ko-regional.md',
              language: 'ko-KR',
              markdown: '본문입니다.',
            );
          }
          return const PostModel(
            slug: 'en-regional',
            title: 'English Architecture Note',
            date: '2026-08-13',
            category: 'Engineering',
            excerpt: 'English summary',
            markdownPath: 'assets/posts/en-regional.md',
            language: 'en-US',
            markdown: 'Body text.',
          );
        },
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: '${RouteManager.postsRoute}/ko-regional',
          child: PostDetailPage(slug: 'ko-regional', service: fakeService),
        ),
      );
      await tester.pumpAndSettle();

      // Matching language (ko UI + ko-KR post): no mismatch banner
      expect(find.text('이 글은 영어로 작성되었습니다.'), findsNothing);
      expect(find.text('This post is written in Korean.'), findsNothing);

      // Mismatched language (ko UI + en-US post): Korean notice shown
      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: '${RouteManager.postsRoute}/en-regional',
          child: PostDetailPage(slug: 'en-regional', service: fakeService),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('이 글은 영어로 작성되었습니다.'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(PostDetailPage),
          matching: find.text('EN'),
        ),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'PostsPage hides pagination for 1 post and renders interactive KO/EN pagination for 10 posts',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      final singleService = _FakePostService(
        onFetchPosts: () async => const [
          PostModel(
            slug: 'only-post',
            title: '단일 포스트',
            date: '2026-08-12',
            category: 'Engineering',
            excerpt: '요약',
            markdownPath: 'assets/posts/only.md',
          ),
        ],
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.postsRoute,
          child: PostsPage(service: singleService),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('단일 포스트'), findsOneWidget);
      expect(find.byIcon(Icons.chevron_right_rounded), findsNothing);

      final tenPosts = List<PostModel>.generate(
        10,
        (i) => PostModel(
          slug: 'post-${i + 1}',
          title: '기술 노트 ${i + 1}',
          date: '2026-08-${(i + 1).toString().padLeft(2, '0')}',
          category: 'Engineering',
          excerpt: '요약 ${i + 1}',
          markdownPath: 'assets/posts/post-${i + 1}.md',
        ),
      );
      final pagedService = _FakePostService(
        onFetchPosts: () async => tenPosts,
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.postsRoute,
          child: PostsPage(service: pagedService),
        ),
      );
      await tester.pumpAndSettle();

      // Page 1 shows post 1..9, not post 10; Korean pagination tooltips present
      expect(find.text('기술 노트 1'), findsOneWidget);
      expect(find.text('기술 노트 10'), findsNothing);
      expect(find.byTooltip('이전 페이지'), findsOneWidget);
      expect(find.byTooltip('다음 페이지'), findsOneWidget);

      // Navigate to page 2
      await tester.ensureVisible(find.text('2'));
      await tester.tap(find.text('2'));
      await tester.pumpAndSettle();

      expect(find.text('기술 노트 10'), findsOneWidget);
      expect(find.text('기술 노트 1'), findsNothing);

      // Switch to EN and verify localized pagination tooltips
      await localeVM.selectLanguageCode('en');
      await tester.pumpAndSettle();

      expect(find.byTooltip('Previous page'), findsOneWidget);
      expect(find.byTooltip('Next page'), findsOneWidget);
    },
  );
}
