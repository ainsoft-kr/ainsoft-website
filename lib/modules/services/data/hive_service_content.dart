import '/modules/locale/data/services/localization_service.dart';
import '/modules/services/data/onsai_service_content.dart';
import '/shared/design/assets.dart';

class HiveServiceContent {
  HiveServiceContent._();

  static const String webUrl = 'https://hive.ain.ai.kr';

  static ServiceScreenshotData get homeScreenshot => ServiceScreenshotData(
        assetPath: AppAssets.hiveHomeScreenshotPath,
        title: LocalizationService.pick(
          ko: '하이브마당 메인 피드 · 커뮤니티',
          en: 'Hive Madang Feed & Communities',
        ),
        caption: LocalizationService.pick(
          ko: '트렌딩·인기·보상순·최신 글과 인기 태그, 한국어 Hive 커뮤니티를 한 화면에서 탐색합니다.',
          en: 'Browse trending, hot, payout, and new posts alongside Korean Hive communities in one view.',
        ),
      );

  static List<ServiceFeatureCardData> get blockchainFeatures => [
        ServiceFeatureCardData(
          number: '01',
          title: LocalizationService.pick(
            ko: '3초 블록 생성 · 수수료 없는 트랜잭션',
            en: '3-Second Blocks · Feel-Free Transactions',
          ),
          description: LocalizationService.pick(
            ko: 'Hive 블록체인은 3초마다 새 블록을 생성하며, 가스비(수수료) 대신 시간에 따라 자동 회복되는 리소스 크레딧(RC)으로 글 작성·댓글·보팅을 처리합니다.',
            en: 'Hive produces blocks every 3 seconds and uses regenerating Resource Credits (RC) instead of gas fees for posting, commenting, and voting.',
          ),
        ),
        ServiceFeatureCardData(
          number: '02',
          title: LocalizationService.pick(
            ko: '콘텐츠 소유권과 검열 저항성',
            en: 'Content Ownership & Censorship Resistance',
          ),
          description: LocalizationService.pick(
            ko: '작성한 글과 댓글, 커뮤니티 기록이 특정 플랫폼 서버가 아닌 분산 원장에 저장되어 작성자가 자신의 계정과 콘텐츠를 온전히 소유합니다.',
            en: 'Posts, comments, and community history live on a decentralized ledger so creators retain true ownership of their accounts and content.',
          ),
        ),
        ServiceFeatureCardData(
          number: '03',
          title: LocalizationService.pick(
            ko: '투명한 보팅 파워와 보상 구조',
            en: 'Transparent Voting & Creator Rewards',
          ),
          description: LocalizationService.pick(
            ko: '독자의 보팅(추천)이 온체인 보상 풀에 투명하게 반영되어 좋은 글을 쓴 창작자와 먼저 발견한 큐레이터 모두에게 보상이 돌아갑니다.',
            en: 'Community upvotes transparently allocate on-chain reward pools to both content creators and early curators.',
          ),
        ),
        ServiceFeatureCardData(
          number: '04',
          title: LocalizationService.pick(
            ko: 'DPoS(위임지분증명) 기반 커뮤니티 거버넌스',
            en: 'DPoS Community Governance',
          ),
          description: LocalizationService.pick(
            ko: '토큰 보유자가 직접 투표로 선출한 증인(Witness) 노드들이 네트워크를 운영·검증하며, 프로토콜 업그레이드와 생태계 기금도 커뮤니티 투표를 거칩니다.',
            en: 'Stakeholder-elected Witness nodes validate blocks under Delegated Proof of Stake, keeping network governance community-driven.',
          ),
        ),
      ];

  static List<ServiceFeatureCardData> get madangFeatures => [
        ServiceFeatureCardData(
          number: '01',
          title: LocalizationService.pick(
            ko: '블로그 · 스레드 · 커뮤니티 통합 탐색',
            en: 'Unified Blogs, Threads & Communities',
          ),
          description: LocalizationService.pick(
            ko: '긴 글 중심의 블로그, 가벼운 소식을 나누는 스레드, 주제별 커뮤니티를 한곳에 모아 Hive 생태계 콘텐츠를 끊김 없이 탐색합니다.',
            en: 'Switch seamlessly between long-form blog posts, short-form threads, and topic communities in one place.',
          ),
        ),
        ServiceFeatureCardData(
          number: '02',
          title: LocalizationService.pick(
            ko: '한국어 중심 지표 · 계정 관리 UI',
            en: 'Korean-First Account & RC Dashboard',
          ),
          description: LocalizationService.pick(
            ko: '리소스 크레딧(RC), 보팅 파워, 팔로워·팔로잉, 태그별 인기글 등 Hive 고유의 온체인 지표를 한국어 환경에 맞춰 직관적으로 제공합니다.',
            en: 'View Resource Credits, voting power, follower graphs, and trending tags through a clean, localized interface.',
          ),
        ),
        ServiceFeatureCardData(
          number: '03',
          title: LocalizationService.pick(
            ko: '가볍고 빠른 웹 프론트엔드',
            en: 'Lightweight & Fast Web Experience',
          ),
          description: LocalizationService.pick(
            ko: 'SvelteKit 기반의 빠른 정적 웹 앱으로 구성해 읽기 크기 조절, 다국어 번역 보기, 실시간 피드 필터링을 쾌적하게 이용할 수 있습니다.',
            en: 'Built as a fast SvelteKit web app with reading-size controls, inline translation helpers, and instant feed filtering.',
          ),
        ),
      ];
}
