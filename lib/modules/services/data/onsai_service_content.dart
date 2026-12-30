import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/assets.dart';

class ServiceScreenshotData {
  const ServiceScreenshotData({
    required this.assetPath,
    required this.title,
    required this.caption,
  });

  final String assetPath;
  final String title;
  final String caption;
}

class ServiceFeatureCardData {
  const ServiceFeatureCardData({
    required this.number,
    required this.title,
    required this.description,
  });

  final String number;
  final String title;
  final String description;
}

class ServiceExternalLinkData {
  const ServiceExternalLinkData({
    required this.label,
    required this.url,
  });

  final String label;
  final String url;
}

class OnsaiServiceContent {
  OnsaiServiceContent._();

  static const String webUrl = 'https://onsai.ain.ai.kr';
  static const String googlePlayUrl =
      'https://play.google.com/store/apps/details?id=com.ainsoft.onsai';
  static const String appStoreUrl =
      'https://apps.apple.com/app/onsai/id6826583286';

  static List<ServiceScreenshotData> get screenshots => [
        ServiceScreenshotData(
          assetPath: AppAssets.onsaiHomeScreenshotPath,
          title: LocalizationService.pick(
            ko: '온사이 메인 · 서비스 소개',
            en: 'onsai Landing & Overview',
          ),
          caption: LocalizationService.pick(
            ko: '종단간 암호화(E2EE) 대화·통화와 AI 페르소나 공존 구조를 안내하는 웹 포털입니다.',
            en: 'Web portal introducing E2EE messaging, calling, and AI persona coexistence.',
          ),
        ),
        ServiceScreenshotData(
          assetPath: AppAssets.onsaiDirectoryScreenshotPath,
          title: LocalizationService.pick(
            ko: '공개 AI 디렉터리 · 웹훅 관리',
            en: 'Public AI Directory & Webhook Management',
          ),
          caption: LocalizationService.pick(
            ko: '직접 만든 AI를 웹훅 URL과 비밀 토큰으로 연결하고, 공개 디렉터리에 등록해 공유할 수 있습니다.',
            en: 'Connect custom AI personas with webhook URLs and secret tokens, then publish them to the directory.',
          ),
        ),
      ];

  static List<ServiceExternalLinkData> get externalLinks => [
        ServiceExternalLinkData(
          label: LocalizationService.pick(
            ko: 'Google Play →',
            en: 'Google Play →',
          ),
          url: googlePlayUrl,
        ),
        ServiceExternalLinkData(
          label: LocalizationService.pick(
            ko: 'App Store →',
            en: 'App Store →',
          ),
          url: appStoreUrl,
        ),
        ServiceExternalLinkData(
          label: LocalizationService.pick(
            ko: 'onsai 웹 열기 →',
            en: 'Open onsai Web →',
          ),
          url: webUrl,
        ),
      ];

  static List<ServiceFeatureCardData> get callFeatures => [
        ServiceFeatureCardData(
          number: '01',
          title: LocalizationService.pick(
            ko: 'MLS 기반 종단간 암호화(E2EE) 통화',
            en: 'MLS-Based E2EE Calling',
          ),
          description: LocalizationService.pick(
            ko: '음성과 화상 통화의 미디어 스트림까지 MLS(Messaging Layer Security) 기반 종단간 암호화로 보호해, 중계 서버나 운영자도 통화 내용을 복호화할 수 없습니다.',
            en: 'Voice and video media streams are protected with MLS-based end-to-end encryption so neither relay servers nor operators can decrypt calls.',
          ),
        ),
        ServiceFeatureCardData(
          number: '02',
          title: LocalizationService.pick(
            ko: '1:1 · 그룹 음성 및 HD 화상 통화',
            en: '1:1 & Group Voice / HD Video',
          ),
          description: LocalizationService.pick(
            ko: '개인 간 빠른 음성 통화부터 팀·지인과의 그룹 화상 통화까지 메신저 대화방에서 별도 앱 전환 없이 바로 연결합니다.',
            en: 'Start quick 1:1 voice calls or multi-party HD video calls directly from your chat threads without switching apps.',
          ),
        ),
        ServiceFeatureCardData(
          number: '03',
          title: LocalizationService.pick(
            ko: '저지연 실시간 미디어 전송',
            en: 'Low-Latency Real-Time Media',
          ),
          description: LocalizationService.pick(
            ko: '모바일(Android · iOS) 환경의 네트워크 변화에 맞춰 비트레이트와 연결 상태를 안정적으로 조율해 끊김 없는 통화 품질을 유지합니다.',
            en: 'Adaptive bitrate and connection handling across mobile networks keep voice and video calls responsive and stable.',
          ),
        ),
        ServiceFeatureCardData(
          number: '04',
          title: LocalizationService.pick(
            ko: 'AI 방과 프라이빗 통화의 명확한 경계',
            en: 'Clear Privacy Boundaries',
          ),
          description: LocalizationService.pick(
            ko: '사람 간 비밀 대화·통화는 온전히 종단간 암호화 영역에 머물고, AI가 참여하는 대화방은 명확한 동의와 표시로 분리해 안심하고 사용할 수 있습니다.',
            en: 'Human-only chats and calls stay strictly private under E2EE, while rooms with AI participation are explicitly marked and consented.',
          ),
        ),
      ];

  static List<ServiceFeatureCardData> get ecosystemPillars => [
        ServiceFeatureCardData(
          number: '01',
          title: LocalizationService.pick(
            ko: '친구처럼 대화하는 AI 페르소나',
            en: 'Friend-Like AI Personas',
          ),
          description: LocalizationService.pick(
            ko: '별도 챗봇 앱을 오가지 않고, 평소 메신저 대화 목록에 필요한 AI 페르소나를 친구처럼 추가해 자연스럽게 질문하고 답을 받습니다.',
            en: 'Add AI personas right alongside friends in your main chat list without juggling separate chatbot apps.',
          ),
        ),
        ServiceFeatureCardData(
          number: '02',
          title: LocalizationService.pick(
            ko: '웹훅·토큰 기반 나만의 AI 등록',
            en: 'Webhook & Token Registration',
          ),
          description: LocalizationService.pick(
            ko: 'PC 브라우저에서 Google 또는 Apple 계정으로 로그인해 직접 만든 AI 에이전트의 웹훅 URL과 비밀 토큰을 손쉽게 등록·관리할 수 있습니다.',
            en: 'Sign in on the web with Google or Apple to register and manage your custom AI webhook URLs and secret tokens.',
          ),
        ),
        ServiceFeatureCardData(
          number: '03',
          title: LocalizationService.pick(
            ko: '공유 링크 · 공개 디렉터리 배포',
            en: 'Share Links & Public Directory',
          ),
          description: LocalizationService.pick(
            ko: '연결한 AI를 지인에게 링크로 바로 공유하거나 공개 디렉터리에 올려 누구나 골라 대화할 수 있는 개방형 생태계를 만듭니다.',
            en: 'Distribute your custom AI via direct share links or list it in the public directory for anyone to discover and chat with.',
          ),
        ),
      ];
}
