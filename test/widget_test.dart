import 'dart:convert';
import 'dart:ui' show PointerDeviceKind;

import 'package:ainsoft_website/core/routing/route_manager.dart';
import 'package:ainsoft_website/modules/contact/controllers/contact_view_model.dart';
import 'package:ainsoft_website/modules/contact/data/services/contact_service.dart';
import 'package:ainsoft_website/modules/contact/views/contact_page.dart';
import 'package:ainsoft_website/modules/contact/views/widgets/contact_form_section.dart';
import 'package:ainsoft_website/modules/home/views/home_page.dart';
import 'package:ainsoft_website/modules/locale/controllers/localization_view_model.dart';
import 'package:ainsoft_website/modules/locale/data/services/localization_service.dart';
import 'package:ainsoft_website/shared/modules/app_shell/app_shell_bottom_nav_bar.dart';
import 'package:ainsoft_website/shared/modules/app_shell/app_shell_layout.dart';
import 'package:ainsoft_website/shared/modules/app_shell/widgets/app_shell_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:responsive_framework/responsive_framework.dart';

import 'helpers/modular_test_helper.dart';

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
  });

  tearDown(() {
    unbindTestModule();
    LocalizationService.changeLocale('ko');
  });

  testWidgets('Desktop Home renders redesigned header and 6 sections', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _buildShellApp(
        localeVM: localeVM,
        currentRoute: RouteManager.initialRoute,
        child: const HomePage(),
      ),
    );
    await tester.pumpAndSettle();

    // Header has 4 nav links + KO|EN + CTA, and no Home/legacy links in desktop header
    final header = find.byType(AppShellHeader);
    expect(
      find.descendant(of: header, matching: find.text('서비스')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: header, matching: find.text('솔루션')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: header, matching: find.text('기술 블로그')),
      findsOneWidget,
    );
    expect(
      find.descendant(of: header, matching: find.text('회사 소개')),
      findsOneWidget,
    );
    expect(find.descendant(of: header, matching: find.text('제품')), findsNothing);
    expect(
      find.descendant(of: header, matching: find.text('AI 구축')),
      findsNothing,
    );
    expect(
      find.descendant(of: header, matching: find.text('적용 사례')),
      findsNothing,
    );
    expect(find.descendant(of: header, matching: find.text('Home')), findsNothing);
    expect(find.descendant(of: header, matching: find.text('KO')), findsOneWidget);
    expect(find.descendant(of: header, matching: find.text('EN')), findsOneWidget);
    expect(
      find.descendant(of: header, matching: find.text('도입 문의')),
      findsOneWidget,
    );

    // No bottom navigation bar on desktop (>=1024px)
    expect(find.byType(AppShellBottomNavBar), findsNothing);
    expect(find.byType(BottomNavigationBar), findsNothing);
    expect(find.byType(NavigationBar), findsNothing);

    // 6 sections on Home, zero legacy fake metric cards or pill chips
    expect(find.text('통제 가능한 AI 에이전트,\n직접 운영하는 서비스.'), findsOneWidget);
    expect(find.text('AINSOFT가 하는 두 가지'), findsOneWidget);
    expect(find.text('에이전트가 준비하고, 사람은 승인만 합니다'), findsOneWidget);
    expect(find.text('승인'), findsOneWidget);
    expect(find.text('이런 팀에서 달라집니다'), findsOneWidget);
    expect(find.text('도입이 부담스럽지 않도록'), findsOneWidget);
    expect(find.text('우리 조직의 첫 에이전트 워크플로우부터 함께 설계해 보세요'), findsOneWidget);

    expect(find.text('AINSOFT PRODUCT SUITE'), findsNothing);
    expect(find.text('From Alert'), findsNothing);

    // Anchor scroll to 5-step flow moves scroll offset down
    final scrollable = tester.widget<SingleChildScrollView>(
      find.byWidgetPredicate(
        (w) => w is SingleChildScrollView && w.scrollDirection == Axis.vertical,
      ),
    );
    expect(scrollable.controller!.offset, equals(0));
    await tester.tap(find.text('어떻게 동작하나요 →'));
    await tester.pumpAndSettle();
    expect(scrollable.controller!.offset, greaterThan(0));
    expect(find.text('에이전트가 준비하고, 사람은 승인만 합니다'), findsOneWidget);

    // Hovering desktop Services nav shows onsai and Hive Madang submenus without "서비스 전체 보기"
    final servicesNav = find.descendant(
      of: header,
      matching: find.text('서비스'),
    );
    await tester.ensureVisible(servicesNav);
    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: Offset.zero);
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(servicesNav));
    await tester.pumpAndSettle();
    expect(find.text('서비스 전체 보기'), findsNothing);
    expect(find.text('onsai (온사이)'), findsOneWidget);
    expect(find.text('하이브마당'), findsWidgets);
  });

  testWidgets(
    'Mobile shell shows floating bottom nav bar with 5 tabs and live KO/EN switch',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.initialRoute,
          child: const HomePage(),
        ),
      );
      await tester.pumpAndSettle();

      final bottomBar = find.byType(AppShellBottomNavBar);
      expect(bottomBar, findsOneWidget);
      expect(
        find.descendant(of: bottomBar, matching: find.text('홈')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('서비스')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('솔루션')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('블로그')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('회사 소개')),
        findsOneWidget,
      );

      final header = find.byType(AppShellHeader);
      expect(
        find.descendant(of: header, matching: find.text('도입 문의')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: header, matching: find.byIcon(Icons.menu)),
        findsOneWidget,
      );

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      expect(find.text('홈'), findsWidgets);
      expect(find.text('서비스'), findsWidgets);
      expect(find.text('└  onsai (온사이)'), findsOneWidget);
      expect(find.text('└  하이브마당'), findsOneWidget);
      expect(find.text('솔루션'), findsWidgets);
      expect(find.text('기술 블로그'), findsWidgets);
      expect(find.text('회사 소개'), findsWidgets);
      expect(find.text('KO'), findsOneWidget);
      expect(find.text('EN'), findsOneWidget);

      // Tapping EN inside open mobile menu sheet updates menu and bottom bar labels live
      await tester.tap(find.text('EN'));
      await tester.pumpAndSettle();
      expect(find.text('Home'), findsWidgets);
      expect(find.text('Services'), findsWidgets);
      expect(
        find.descendant(of: bottomBar, matching: find.text('Home')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('Services')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('Solutions')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('Blog')),
        findsOneWidget,
      );
      expect(
        find.descendant(of: bottomBar, matching: find.text('About')),
        findsOneWidget,
      );
    },
  );

  testWidgets('Live KO/EN toggle updates Contact copy and preserves scroll offset', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      _buildShellApp(
        localeVM: localeVM,
        currentRoute: RouteManager.contactRoute,
        child: const ContactPage(),
      ),
    );
    await tester.pumpAndSettle();

    final scrollable = tester.widget<SingleChildScrollView>(
      find.byWidgetPredicate(
        (w) => w is SingleChildScrollView && w.scrollDirection == Axis.vertical,
      ),
    );
    final controller = scrollable.controller!;
    controller.jumpTo(180);
    await tester.pump();
    expect(controller.offset, closeTo(180, 1));

    expect(find.text('파트너십'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Start a conversation'), findsOneWidget);
    expect(find.text('Reply within 1 business day'), findsOneWidget);
    expect(find.text('admin@ain.ai.kr'), findsWidgets);
    expect(find.text('+82 10-2146-0818'), findsWidgets);
    expect(controller.offset, closeTo(180, 1));
  });

  testWidgets(
    'ContactPage in EN mode sends canonical inquiry type and handles error fallback',
    (tester) async {
      tester.view.physicalSize = const Size(1280, 1000);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.reset);

      await localeVM.selectLanguageCode('en');

      Map<String, dynamic>? capturedPayload;
      var shouldFail = false;

      final viewModel = ContactViewModel(
        service: ContactService(
          endpoint: 'https://example.test/contact',
          client: MockClient((request) async {
            if (shouldFail) {
              return http.Response('{"error":"server_error"}', 500);
            }
            capturedPayload = jsonDecode(request.body) as Map<String, dynamic>;
            return http.Response('{"ok":true}', 200);
          }),
        ),
      );

      await tester.pumpWidget(
        _buildShellApp(
          localeVM: localeVM,
          currentRoute: RouteManager.contactRoute,
          child: ContactPage(viewModel: viewModel),
        ),
      );
      await tester.pumpAndSettle();

      // Form and direct contact info are visible above the fold
      expect(find.text('Adoption Inquiry'), findsOneWidget);
      expect(find.text('PoC / Demo'), findsOneWidget);
      expect(find.text('Other'), findsOneWidget);
      expect(find.text('Reply within 1 business day'), findsOneWidget);

      // Select non-default 'Other' (maps to canonical '기타')
      await tester.tap(find.text('Other'));
      await tester.pump();

      await tester.enterText(
        find.widgetWithText(TextFormField, 'Name *'),
        'Alex Kim',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Company'),
        'Acme Ops',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Email *'),
        'alex@acme.example',
      );
      await tester.enterText(
        find.widgetWithText(TextFormField, 'Message *'),
        'Interested in PoC for on-prem incident automation.',
      );
      await tester.ensureVisible(find.byType(Checkbox));
      await tester.tap(find.byType(Checkbox));
      await tester.pump();

      // First test error path with email fallback scoped inside ContactFormSection
      shouldFail = true;
      await tester.ensureVisible(find.text('Send Inquiry'));
      await tester.tap(find.text('Send Inquiry'));
      await tester.pumpAndSettle();

      final formSection = find.byType(ContactFormSection);
      expect(
        find.descendant(
          of: formSection,
          matching: find.textContaining('admin@ain.ai.kr'),
        ),
        findsOneWidget,
      );

      // Now test success path and verify canonical server payload ('기타')
      shouldFail = false;
      await tester.tap(find.text('Send Inquiry'));
      await tester.pumpAndSettle();

      expect(capturedPayload, isNotNull);
      expect(
        (capturedPayload!['fields'] as Map<String, dynamic>)['문의 유형'],
        equals('기타'),
      );
      expect(capturedPayload!['website'], equals(''));
      expect(find.text('Your inquiry has been received.'), findsOneWidget);
      expect(
        find.text(
          'We will review your message and reply to alex@acme.example within 1 business day.',
        ),
        findsOneWidget,
      );
    },
  );
}
