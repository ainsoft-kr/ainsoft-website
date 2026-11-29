import '/modules/locale/data/services/localization_service.dart';

class ProductItemData {
  const ProductItemData({
    required this.name,
    required this.role,
    required this.summary,
    required this.highlights,
  });

  final String name;
  final String role;
  final String summary;
  final List<String> highlights;
}

class ProductAdoptionModeData {
  const ProductAdoptionModeData({
    required this.number,
    required this.title,
    required this.description,
  });

  final String number;
  final String title;
  final String description;
}

class ProductTechSpecData {
  const ProductTechSpecData({
    required this.productName,
    required this.architectureSummary,
    required this.details,
  });

  final String productName;
  final String architectureSummary;
  final List<String> details;
}

class ProductRepoLinkData {
  const ProductRepoLinkData({
    required this.label,
    required this.subtitle,
    required this.url,
  });

  final String label;
  final String subtitle;
  final String url;
}

class ProductsContent {
  ProductsContent._();

  static List<ProductItemData> get products => [
        ProductItemData(
          name: 'AISOpsFlow',
          role: LocalizationService.pick(
            ko: '운영 자동화 플랫폼',
            en: 'Ops Automation Platform',
          ),
          summary: LocalizationService.pick(
            ko: '장애·티켓·운영 알림이 들어오면 담당자 승인만 거쳐 정해진 대응과 보고까지 자동으로 처리합니다.',
            en: 'Turns incoming alerts and tickets into approved remediation workflows with automatic reporting.',
          ),
          highlights: [
            LocalizationService.pick(
              ko: '감지 → 승인 → 실행 → 보고 흐름을 표준화해 야간·반복 대응 부담을 줄입니다.',
              en: 'Standardizes detect, approve, execute, and report steps to cut repetitive on-call work.',
            ),
            LocalizationService.pick(
              ko: '실제 실행은 고객사 내부 환경에서 동작해 보안 경계를 유지합니다.',
              en: 'Runs execution inside your own network boundary so sensitive infrastructure stays private.',
            ),
            LocalizationService.pick(
              ko: 'Slack, 이메일, Telegram, Kakao 등 기존 업무 채널에 바로 연결합니다.',
              en: 'Connects directly to Slack, email, Telegram, Kakao, and existing ops tools.',
            ),
          ],
        ),
        ProductItemData(
          name: 'Ainsoft RAG',
          role: LocalizationService.pick(
            ko: '내장형 지식검색 엔진',
            en: 'Embedded Knowledge Search',
          ),
          summary: LocalizationService.pick(
            ko: '매뉴얼, 사내 정책, 과거 장애 이력을 기존 포털과 운영 시스템 안에서 권한에 맞춰 바로 찾아줍니다.',
            en: 'Brings permission-aware search over runbooks, policies, and incident history directly into your apps.',
          ),
          highlights: [
            LocalizationService.pick(
              ko: '별도 외부 검색 인프라 없이 사내 서비스와 관리자 시스템에 직접 내장할 수 있습니다.',
              en: 'Embeds directly into internal portals and services without managing a separate search cluster.',
            ),
            LocalizationService.pick(
              ko: '기존 접근 권한을 그대로 반영해 볼 수 있는 문서만 근거로 제시합니다.',
              en: 'Enforces document-level access controls so every user only sees authorized sources.',
            ),
            LocalizationService.pick(
              ko: '질문에 맞는 근거 문서를 우선 정렬해 운영자와 실무자의 판단 속도를 높입니다.',
              en: 'Surfaces ranked, verifiable source passages so teams make faster operational decisions.',
            ),
          ],
        ),
      ];

  static List<ProductAdoptionModeData> get adoptionModes => [
        ProductAdoptionModeData(
          number: '01',
          title: LocalizationService.pick(
            ko: '두 제품 함께 도입',
            en: 'Adopt Both Together',
          ),
          description: LocalizationService.pick(
            ko: '알림이 오면 Ainsoft RAG가 근거와 과거 이력을 찾고, AISOpsFlow가 승인·실행·보고까지 이어주는 완결형 운영 자동화 구성입니다.',
            en: 'Combine Ainsoft RAG for instant runbook context with AISOpsFlow for human-approved execution and reporting.',
          ),
        ),
        ProductAdoptionModeData(
          number: '02',
          title: LocalizationService.pick(
            ko: 'AISOpsFlow 단독 도입',
            en: 'Start with AISOpsFlow',
          ),
          description: LocalizationService.pick(
            ko: '반복되는 장애 조치, 티켓 분기, 채널 보고가 먼저 급한 팀에 적합합니다. 핵심 워크플로우 하나부터 빠르게 자동화할 수 있습니다.',
            en: 'Best when repetitive incident fixes, ticket routing, and channel reporting are your immediate bottleneck.',
          ),
        ),
        ProductAdoptionModeData(
          number: '03',
          title: LocalizationService.pick(
            ko: 'Ainsoft RAG 단독 도입',
            en: 'Start with Ainsoft RAG',
          ),
          description: LocalizationService.pick(
            ko: '사내 포털이나 업무 앱에 문서·정책·장애 이력 검색을 먼저 붙이고 싶을 때 선택합니다. 추후 워크플로우 실행과 자연스럽게 연결됩니다.',
            en: 'Best when you want embedded document and policy search inside an existing portal or Java backend first.',
          ),
        ),
      ];

  static List<ProductTechSpecData> get techSpecs => [
        ProductTechSpecData(
          productName: 'AISOpsFlow',
          architectureSummary: LocalizationService.pick(
            ko: 'Haskell Core + 온프레미스 Runner 하이브리드 런타임',
            en: 'Haskell Core + On-Premises Runner Hybrid Runtime',
          ),
          details: [
            LocalizationService.pick(
              ko: '제어·정책을 담당하는 Core와 고객망 내부 실행을 담당하는 Runner를 gRPC streaming + mTLS로 연결',
              en: 'Separates control-plane Core from on-prem execution Runner over gRPC streaming with mTLS',
            ),
            LocalizationService.pick(
              ko: 'alerts → approval → actions → reporting 상태 머신을 선언형 워크플로우로 관리',
              en: 'Explicit workflow engine for alerts → approval → actions → reporting lifecycles',
            ),
            LocalizationService.pick(
              ko: 'Slack, Email, Telegram, Kakao 등 채널·도구 확장을 HTTP/JSON 기반 Plugin SDK & Catalog로 분리',
              en: 'HTTP/JSON contract-based Plugin SDK and Plugin Catalog for Slack, Email, Telegram, and Kakao',
            ),
          ],
        ),
        ProductTechSpecData(
          productName: 'Ainsoft RAG',
          architectureSummary: LocalizationService.pick(
            ko: 'Apache Lucene 임베디드 엔진 + Spring Boot Starter',
            en: 'Apache Lucene Embedded Engine + Spring Boot Starter',
          ),
          details: [
            LocalizationService.pick(
              ko: 'Lucene 기반 임베디드 엔진으로 외부 검색 서버 의존성 없이 애플리케이션 내부에 직접 통합',
              en: 'Lucene-based embedded retrieval engine that runs directly inside your JVM application',
            ),
            LocalizationService.pick(
              ko: 'Hybrid retrieval, ACL, snapshot/restore, contextual indexing, reranker, corrective retrieval, hierarchical summaries 지원',
              en: 'Supports hybrid retrieval, ACL filtering, snapshot/restore, contextual indexing, reranking, corrective retrieval, and hierarchical summaries',
            ),
            LocalizationService.pick(
              ko: 'chunker·embedding·parser·reranker 모듈 조합 또는 Spring Boot Autoconfigure / Starter로 즉시 연동',
              en: 'Composable chunker, embedding, parser, and reranker modules with drop-in Spring Boot autoconfiguration',
            ),
          ],
        ),
      ];

  static List<ProductRepoLinkData> get repositories => [
        ProductRepoLinkData(
          label: 'aisopsflow-plugin-sdk',
          subtitle: LocalizationService.pick(
            ko: 'AISOpsFlow 채널·도구 플러그인 SDK',
            en: 'AISOpsFlow channel & tool Plugin SDK',
          ),
          url: 'https://github.com/ainsoft-kr/aisopsflow-plugin-sdk',
        ),
        ProductRepoLinkData(
          label: 'aisopsflow-plugin-catalog',
          subtitle: LocalizationService.pick(
            ko: 'AISOpsFlow 공식 플러그인 카탈로그',
            en: 'AISOpsFlow official Plugin Catalog',
          ),
          url: 'https://github.com/ainsoft-kr/aisopsflow-plugin-catalog',
        ),
        ProductRepoLinkData(
          label: 'ainsoft-rag-spring-boot-autoconfigure',
          subtitle: LocalizationService.pick(
            ko: 'Ainsoft RAG Spring Boot 자동 구성 모듈',
            en: 'Ainsoft RAG Spring Boot autoconfiguration',
          ),
          url:
              'https://github.com/ainsoft-kr/ainsoft-rag-spring-boot-autoconfigure',
        ),
        ProductRepoLinkData(
          label: 'ainsoft-rag-spring-boot-starter',
          subtitle: LocalizationService.pick(
            ko: 'Ainsoft RAG Spring Boot 스타터',
            en: 'Ainsoft RAG Spring Boot starter',
          ),
          url: 'https://github.com/ainsoft-kr/ainsoft-rag-spring-boot-starter',
        ),
      ];
}
