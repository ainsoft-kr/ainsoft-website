import '/modules/locale/data/services/localization_service.dart';

class SolutionEngineData {
  const SolutionEngineData({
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

class SolutionAdoptionModeData {
  const SolutionAdoptionModeData({
    required this.number,
    required this.title,
    required this.description,
  });

  final String number;
  final String title;
  final String description;
}

class SolutionScenarioData {
  const SolutionScenarioData({
    required this.who,
    required this.category,
    required this.title,
    required this.before,
    required this.after,
  });

  final String who;
  final String category;
  final String title;
  final String before;
  final String after;
}

class SolutionTechSpecData {
  const SolutionTechSpecData({
    required this.productName,
    required this.architectureSummary,
    required this.details,
  });

  final String productName;
  final String architectureSummary;
  final List<String> details;
}

class SolutionRepoLinkData {
  const SolutionRepoLinkData({
    required this.label,
    required this.subtitle,
    required this.url,
  });

  final String label;
  final String subtitle;
  final String url;
}

class SolutionsContent {
  SolutionsContent._();

  static List<SolutionEngineData> get engines => [
        SolutionEngineData(
          name: 'AISOpsFlow',
          role: LocalizationService.pick(
            ko: '에이전트 실행·승인 거버넌스 엔진',
            en: 'Agent Execution & Approval Engine',
          ),
          summary: LocalizationService.pick(
            ko: '에이전트가 장애·티켓·운영 이벤트를 감지해도 실제 명령은 담당자의 승인 게이트를 통과한 뒤 고객망 내부 Runner에서만 실행됩니다.',
            en: 'Agents prepare diagnoses and action plans, but production commands execute only on your on-prem Runner after human approval.',
          ),
          highlights: [
            LocalizationService.pick(
              ko: '감지 → 승인 → 실행 → 보고 상태 머신으로 Human-in-the-loop 통제와 감사 로그를 기본 제공합니다.',
              en: 'Built-in human-in-the-loop approval gates and audit trails across detect, approve, execute, and report stages.',
            ),
            LocalizationService.pick(
              ko: '실행 주체인 Runner가 고객사 사내망 내부에서 동작해 민감한 인프라와 자격 증명을 외부에 노출하지 않습니다.',
              en: 'On-premises Runner executes inside your network boundary so infrastructure credentials never leave your environment.',
            ),
            LocalizationService.pick(
              ko: 'Slack, 이메일, Telegram, Kakao 등 기존 업무 채널에서 바로 승인하고 처리 결과를 받아볼 수 있습니다.',
              en: 'Approve actions and receive execution reports directly in Slack, email, Telegram, Kakao, and existing ops channels.',
            ),
          ],
        ),
        SolutionEngineData(
          name: 'Ainsoft RAG',
          role: LocalizationService.pick(
            ko: '권한 인식 내장형 지식 레이어',
            en: 'Permission-Aware Knowledge Layer',
          ),
          summary: LocalizationService.pick(
            ko: '별도 외부 벡터DB나 검색 서버 없이 사내 앱과 에이전트 백엔드에 직접 내장되어, 사용자 권한에 맞는 근거 문서만 안전하게 찾아줍니다.',
            en: 'Embeds directly into internal apps and agent backends without external search clusters, enforcing document-level ACLs.',
          ),
          highlights: [
            LocalizationService.pick(
              ko: '외부 검색 클러스터 운영 부담 없이 JVM·Spring 기반 사내 시스템에 바로 내장할 수 있습니다.',
              en: 'Embeds directly into JVM and Spring services without operating a separate vector or search cluster.',
            ),
            LocalizationService.pick(
              ko: '문서 단위 접근 권한(ACL)을 검색 시점에 강제해 권한 없는 에이전트나 사용자의 정보 열람을 차단합니다.',
              en: 'Enforces document-level ACLs at retrieval time so agents only surface sources the requester is authorized to view.',
            ),
            LocalizationService.pick(
              ko: '하이브리드 검색·재정렬·검증 검색으로 출처가 분명한 근거 문서를 제시해 에이전트 환각을 최소화합니다.',
              en: 'Combines hybrid retrieval, reranking, and corrective retrieval to ground agent responses in verifiable sources.',
            ),
          ],
        ),
      ];

  static List<SolutionAdoptionModeData> get adoptionModes => [
        SolutionAdoptionModeData(
          number: '01',
          title: LocalizationService.pick(
            ko: '에이전트 실행·지식 통합 도입',
            en: 'Unified Execution & Knowledge',
          ),
          description: LocalizationService.pick(
            ko: 'Ainsoft RAG가 권한에 맞는 근거와 과거 이력을 찾고, AISOpsFlow가 승인·실행·보고까지 통제하는 완결형 에이전트 거버넌스 구성입니다.',
            en: 'Combine Ainsoft RAG for permission-aware context with AISOpsFlow for human-approved execution and audit logging.',
          ),
        ),
        SolutionAdoptionModeData(
          number: '02',
          title: LocalizationService.pick(
            ko: 'AISOpsFlow 승인·실행 레이어 단독 도입',
            en: 'Start with AISOpsFlow',
          ),
          description: LocalizationService.pick(
            ko: '이미 사용 중인 LLM이나 에이전트에 안전한 승인 게이트와 온프레미스 실행 통제만 먼저 붙이고 싶을 때 적합합니다.',
            en: 'Best when you already have models or scripts and need human approval gates and on-prem execution guardrails first.',
          ),
        ),
        SolutionAdoptionModeData(
          number: '03',
          title: LocalizationService.pick(
            ko: 'Ainsoft RAG 권한 검색 레이어 단독 도입',
            en: 'Start with Ainsoft RAG',
          ),
          description: LocalizationService.pick(
            ko: '사내 포털이나 에이전트 API에 권한 기반 문서 검색을 먼저 내장하고, 이후 승인 기반 실행 워크플로우로 확장할 수 있습니다.',
            en: 'Best when you want permission-aware retrieval inside an existing Java backend before adding automated execution.',
          ),
        ),
      ];

  static List<SolutionScenarioData> get scenarios => [
        SolutionScenarioData(
          who: LocalizationService.pick(
            ko: 'IT 운영 · 관제',
            en: 'IT Ops & Monitoring',
          ),
          category: 'AISOpsFlow + Ainsoft RAG',
          title: LocalizationService.pick(
            ko: '야간 장애 에이전트 대응',
            en: 'After-Hours Incident Agent',
          ),
          before: LocalizationService.pick(
            ko: '알림이 울리면 당직자가 매뉴얼을 뒤지고 직접 명령을 실행하느라 대응이 지연되거나 실수 위험이 큼',
            en: 'On-call engineers manually hunt through runbooks and execute risky commands under time pressure.',
          ),
          after: LocalizationService.pick(
            ko: '에이전트가 근거 문서와 조치안을 정리해 올리고, 담당자 승인 한 번으로 사내 Runner가 안전하게 실행·보고',
            en: 'The agent surfaces runbook context and a remediation plan; one human approval triggers governed execution and reporting.',
          ),
        ),
        SolutionScenarioData(
          who: LocalizationService.pick(
            ko: '사내 서비스데스크',
            en: 'Internal Service Desk',
          ),
          category: 'Ainsoft RAG',
          title: LocalizationService.pick(
            ko: '권한 기반 사내 정책·매뉴얼 응답',
            en: 'Permission-Scoped Policy Q&A',
          ),
          before: LocalizationService.pick(
            ko: '부서별 권한이 다른 문서를 챗봇에 넣기 어려워 반복 문의가 그대로 담당자에게 몰림',
            en: 'Teams avoid connecting sensitive internal docs to bots because of permission leaks, leaving tickets to pile up.',
          ),
          after: LocalizationService.pick(
            ko: '요청자 권한에 맞는 문서만 검색해 출처와 함께 답하고, 필요한 승인 요청만 담당 팀으로 전달',
            en: 'Retrieval honors existing ACLs with verifiable citations, escalating only genuine approval requests.',
          ),
        ),
        SolutionScenarioData(
          who: LocalizationService.pick(
            ko: '규제 산업 · 온프레미스',
            en: 'Regulated On-Premises',
          ),
          category: LocalizationService.pick(
            ko: '통합 거버넌스',
            en: 'Unified Governance',
          ),
          title: LocalizationService.pick(
            ko: '망분리·사내망 에이전트 실행',
            en: 'Air-Gapped Agent Execution',
          ),
          before: LocalizationService.pick(
            ko: '외부 클라우드 에이전트 호출과 데이터 반출 우려 때문에 AI 자동화 도입 자체를 보류',
            en: 'Data-residency and audit rules block cloud-hosted agent tools from touching internal systems.',
          ),
          after: LocalizationService.pick(
            ko: '검색과 실행 모두 고객망 내부에서 동작하고, 모든 승인·실행 이력이 감사 로그로 남아 안심하고 운영',
            en: 'Both retrieval and execution stay inside your network boundary with complete approval and action audit logs.',
          ),
        ),
      ];

  static List<SolutionTechSpecData> get techSpecs => [
        SolutionTechSpecData(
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
              en: 'Declarative workflow state machine for alerts → approval → actions → reporting lifecycles',
            ),
            LocalizationService.pick(
              ko: 'Slack, Email, Telegram, Kakao 등 채널·도구 확장을 HTTP/JSON 기반 Plugin SDK & Catalog로 분리',
              en: 'HTTP/JSON contract-based Plugin SDK and Plugin Catalog for Slack, Email, Telegram, and Kakao',
            ),
          ],
        ),
        SolutionTechSpecData(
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

  static List<SolutionRepoLinkData> get repositories => [
        SolutionRepoLinkData(
          label: 'aisopsflow-plugin-sdk',
          subtitle: LocalizationService.pick(
            ko: 'AISOpsFlow 채널·도구 플러그인 SDK',
            en: 'AISOpsFlow channel & tool Plugin SDK',
          ),
          url: 'https://github.com/ainsoft-kr/aisopsflow-plugin-sdk',
        ),
        SolutionRepoLinkData(
          label: 'aisopsflow-plugin-catalog',
          subtitle: LocalizationService.pick(
            ko: 'AISOpsFlow 공식 플러그인 카탈로그',
            en: 'AISOpsFlow official Plugin Catalog',
          ),
          url: 'https://github.com/ainsoft-kr/aisopsflow-plugin-catalog',
        ),
        SolutionRepoLinkData(
          label: 'ainsoft-rag-spring-boot-autoconfigure',
          subtitle: LocalizationService.pick(
            ko: 'Ainsoft RAG Spring Boot 자동 구성 모듈',
            en: 'Ainsoft RAG Spring Boot autoconfiguration',
          ),
          url:
              'https://github.com/ainsoft-kr/ainsoft-rag-spring-boot-autoconfigure',
        ),
        SolutionRepoLinkData(
          label: 'ainsoft-rag-spring-boot-starter',
          subtitle: LocalizationService.pick(
            ko: 'Ainsoft RAG Spring Boot 스타터',
            en: 'Ainsoft RAG Spring Boot starter',
          ),
          url: 'https://github.com/ainsoft-kr/ainsoft-rag-spring-boot-starter',
        ),
      ];
}
