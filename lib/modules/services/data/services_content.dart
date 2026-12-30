import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/assets.dart';

class LiveServiceItemData {
  const LiveServiceItemData({
    required this.name,
    required this.category,
    required this.summary,
    required this.highlights,
    required this.detailLabel,
    required this.detailRoute,
    required this.actionLabel,
    required this.url,
    required this.screenshotAssetPath,
  });

  final String name;
  final String category;
  final String summary;
  final List<String> highlights;
  final String detailLabel;
  final String detailRoute;
  final String actionLabel;
  final String url;
  final String screenshotAssetPath;
}

class ServicePrincipleData {
  const ServicePrincipleData({
    required this.number,
    required this.title,
    required this.description,
  });

  final String number;
  final String title;
  final String description;
}

class ServicesContent {
  ServicesContent._();

  static List<LiveServiceItemData> get services => [
        LiveServiceItemData(
          name: LocalizationService.pick(ko: 'onsai (온사이)', en: 'onsai'),
          category: LocalizationService.pick(
            ko: 'E2EE 보안 메신저 · AI 페르소나 플랫폼',
            en: 'E2EE Messenger & AI Persona Platform',
          ),
          summary: LocalizationService.pick(
            ko: '사람 간의 1:1·단체 대화와 음성·영상 통화를 MLS 기반 종단간 암호화(E2EE)로 지키면서, 필요한 AI 페르소나를 친구처럼 추가해 함께 대화할 수 있는 메신저입니다.',
            en: 'Protect 1:1 and group chats plus voice/video calls with MLS-based end-to-end encryption, while adding AI personas into the same chat list.',
          ),
          highlights: [
            LocalizationService.pick(
              ko: '일반 메신저 대화 목록에서 친구와 이야기하듯 AI와 대화하고, AI 참여 방은 명확한 동의와 표시로 구분합니다.',
              en: 'Chat with AI personas right inside your regular conversation list, with explicit consent and indicators whenever AI joins a room.',
            ),
            LocalizationService.pick(
              ko: 'MLS 기반 종단간 암호화(E2EE)로 사람 간 대화와 통화 내용을 운영자조차 열람할 수 없도록 보호합니다.',
              en: 'MLS-based end-to-end encryption keeps human chats and voice/video calls private even from the platform operator.',
            ),
            LocalizationService.pick(
              ko: '웹훅과 토큰으로 직접 만든 AI를 간편하게 연결하고, 공유 링크나 공개 디렉터리를 통해 다른 사람과 함께 쓸 수 있습니다.',
              en: 'Connect custom AI agents via webhooks and tokens, and distribute them through share links or the public directory.',
            ),
          ],
          detailLabel: LocalizationService.pick(
            ko: '자세히 보기 →',
            en: 'View details →',
          ),
          detailRoute: RouteManager.onsaiServiceRoute,
          actionLabel: LocalizationService.pick(
            ko: '사이트 바로가기 ↗',
            en: 'Open site ↗',
          ),
          url: 'https://onsai.ain.ai.kr',
          screenshotAssetPath: AppAssets.onsaiHomeScreenshotPath,
        ),
        LiveServiceItemData(
          name: LocalizationService.pick(
            ko: '하이브마당 (Hive Madang)',
            en: 'Hive Madang',
          ),
          category: LocalizationService.pick(
            ko: 'Hive 기반 한국어 커뮤니티 플랫폼',
            en: 'Korean Hive Community Platform',
          ),
          summary: LocalizationService.pick(
            ko: '블로그, 스레드, 커뮤니티를 한곳에서 즐길 수 있는 Hive 생태계 기반 한국어 소셜 플랫폼입니다.',
            en: 'A Korean social platform on the Hive ecosystem bringing together blogs, threads, and communities in one fast web experience.',
          ),
          highlights: [
            LocalizationService.pick(
              ko: '긴 글 중심의 블로그, 짧은 생각을 나누는 스레드, 주제별 커뮤니티를 하나의 화면 흐름으로 통합 탐색합니다.',
              en: 'Explore long-form blogs, quick threads, and topic communities in one cohesive web flow.',
            ),
            LocalizationService.pick(
              ko: '리소스 크레딧, 보팅 파워, 팔로워·팔로잉 등 Hive 계정 지표를 직관적인 한국어 UI로 관리할 수 있습니다.',
              en: 'Manage resource credits, voting power, and follower graphs through a clean Korean-first interface.',
            ),
            LocalizationService.pick(
              ko: '가볍고 빠른 웹 앱 구조로 창작자와 독자가 부담 없이 소통하고 기록을 남길 수 있는 열린 공간을 지향합니다.',
              en: 'Built as a lightweight, fast web application so writers and readers can publish and connect without friction.',
            ),
          ],
          detailLabel: LocalizationService.pick(
            ko: '자세히 보기 →',
            en: 'View details →',
          ),
          detailRoute: RouteManager.hiveServiceRoute,
          actionLabel: LocalizationService.pick(
            ko: '사이트 바로가기 ↗',
            en: 'Open site ↗',
          ),
          url: 'https://hive.ain.ai.kr',
          screenshotAssetPath: AppAssets.hiveHomeScreenshotPath,
        ),
      ];

  static List<ServicePrincipleData> get principles => [
        ServicePrincipleData(
          number: '01',
          title: LocalizationService.pick(
            ko: '프라이버시와 투명한 경계',
            en: 'Privacy & clear boundaries',
          ),
          description: LocalizationService.pick(
            ko: '사람 간 대화는 E2EE로 지키고, AI가 개입하는 지점과 데이터 경계는 사용자가 언제든 명확히 인지할 수 있게 설계합니다.',
            en: 'Human conversations stay protected by E2EE, while every AI touchpoint and data boundary remains explicit to the user.',
          ),
        ),
        ServicePrincipleData(
          number: '02',
          title: LocalizationService.pick(
            ko: '개방형 연동과 확장성',
            en: 'Open integration',
          ),
          description: LocalizationService.pick(
            ko: '웹훅·토큰 기반 AI 연결과 개방형 생태계 연동을 통해 외부 에이전트와 커뮤니티 도구가 자연스럽게 합류할 수 있습니다.',
            en: 'Webhook-and-token agent registration and open ecosystem protocols let external AI agents and community tools plug in cleanly.',
          ),
        ),
        ServicePrincipleData(
          number: '03',
          title: LocalizationService.pick(
            ko: '실서비스 운영으로 검증된 안정성',
            en: 'Production-tested reliability',
          ),
          description: LocalizationService.pick(
            ko: '실제 사용자 트래픽과 메신저·웹 플랫폼을 직접 운영하며 쌓은 아키텍처 경험이 엔터프라이즈 AI 솔루션 품질로 이어집니다.',
            en: 'Operating live messaging and web platforms in production directly informs the reliability of our enterprise AI solutions.',
          ),
        ),
      ];
}
