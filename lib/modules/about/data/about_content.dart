import '/modules/locale/data/services/localization_service.dart';

class WayOfWorkingData {
  const WayOfWorkingData({
    required this.number,
    required this.title,
    required this.description,
  });

  final String number;
  final String title;
  final String description;
}

class FounderExperienceData {
  const FounderExperienceData({
    required this.label,
    required this.detail,
  });

  final String label;
  final String detail;
}

class FounderProfileData {
  const FounderProfileData({
    required this.name,
    required this.role,
    required this.location,
    required this.bioParagraphs,
    required this.experiences,
    required this.educationLabel,
    required this.education,
  });

  final String name;
  final String role;
  final String location;
  final List<String> bioParagraphs;
  final List<FounderExperienceData> experiences;
  final String educationLabel;
  final String education;
}

class AboutContent {
  AboutContent._();

  static List<WayOfWorkingData> get waysOfWorking => [
        WayOfWorkingData(
          number: '01',
          title: LocalizationService.pick(
            ko: '현장의 흐름부터 정리합니다',
            en: 'Start from real workflows',
          ),
          description: LocalizationService.pick(
            ko: '화려한 데모보다 운영팀과 현업이 매일 부딪히는 반복 업무와 병목을 먼저 파악하고, 실행과 검색이 들어갈 지점을 분명하게 나눕니다.',
            en: 'We map the recurring bottlenecks your team actually deals with before proposing automation or AI components.',
          ),
        ),
        WayOfWorkingData(
          number: '02',
          title: LocalizationService.pick(
            ko: '보안 경계와 기존 도구를 존중합니다',
            en: 'Respect security boundaries',
          ),
          description: LocalizationService.pick(
            ko: '데이터를 외부로 내보내지 않는 온프레미스·하이브리드 구조를 우선하며, Slack·이메일·사내 포털 등 이미 쓰는 시스템 위에 자연스럽게 연결합니다.',
            en: 'We design for on-premises and hybrid execution boundaries while integrating cleanly with your existing channels and portals.',
          ),
        ),
        WayOfWorkingData(
          number: '03',
          title: LocalizationService.pick(
            ko: '작게 검증하고 안전하게 확장합니다',
            en: 'Prove value small, scale safely',
          ),
          description: LocalizationService.pick(
            ko: '전체 시스템을 한 번에 교체하지 않고 핵심 워크플로우 하나나 짧은 PoC로 효과를 검증한 뒤, 신뢰가 쌓인 흐름만 단계적으로 넓혀갑니다.',
            en: 'Rather than risky big-bang rewrites, we start with a scoped PoC or single workflow and expand only what works.',
          ),
        ),
      ];

  static FounderProfileData get founderProfile => FounderProfileData(
        name: LocalizationService.pick(ko: '박영규', en: 'Youngkyu Park'),
        role: LocalizationService.pick(
          ko: '대표 · Senior Software Engineer',
          en: 'Founder · Senior Software Engineer',
        ),
        location: LocalizationService.pick(
          ko: '전라남도 나주시, 대한민국',
          en: 'Naju, South Korea',
        ),
        bioParagraphs: [
          LocalizationService.pick(
            ko: '깔끔한 아키텍처와 실용적인 도구, 그리고 고객과의 긴밀한 협업으로 실제 운영 문제를 푸는 시니어 소프트웨어 엔지니어입니다.',
            en: 'Senior software engineer focused on clean architecture, pragmatic tooling, and solving real operational problems in close collaboration with teams.',
          ),
          LocalizationService.pick(
            ko: 'JVM·Python 백엔드, 클라우드·DevOps, 데이터 집약 시스템, 로우코드·노코드 플랫폼까지 폭넓게 다뤄왔으며, 공공기관과 엔터프라이즈 환경에서 프로덕션 시스템을 꾸준히 구축해 왔습니다.',
            en: 'Experienced across JVM and Python backends, cloud and DevOps infrastructure, data-intensive systems, and enterprise platforms built for both public and private organizations.',
          ),
          LocalizationService.pick(
            ko: '현재 AINSOFT에서 엔터프라이즈 AI 에이전트 솔루션(AISOpsFlow · Ainsoft RAG)을 설계·구현하고, 온사이(onsai)와 하이브마당(Hive Madang) 같은 자체 서비스를 직접 운영하고 있습니다.',
            en: 'At AINSOFT, he leads the architecture of enterprise AI agent solutions (AISOpsFlow · Ainsoft RAG) and operates live platforms including onsai and Hive Madang.',
          ),
        ],
        experiences: [
          FounderExperienceData(
            label: LocalizationService.pick(
              ko: '솔루션 및 서비스 개발',
              en: 'Solutions & Platform Engineering',
            ),
            detail: LocalizationService.pick(
              ko: 'AINSOFT(AISOpsFlow · Ainsoft RAG · onsai · 하이브마당) 및 FavoriteMedium에서 에이전트 거버넌스, 지식검색, E2EE 메신저, 웹 커뮤니티 플랫폼 설계 및 구현',
              en: 'Led architecture and delivery at AINSOFT (AISOpsFlow, Ainsoft RAG, onsai, Hive Madang) and FavoriteMedium across agent governance, search, E2EE messaging, and web platforms.',
            ),
          ),
          FounderExperienceData(
            label: LocalizationService.pick(
              ko: '엔터프라이즈·공공 프로젝트',
              en: 'Enterprise & Public Delivery',
            ),
            detail: LocalizationService.pick(
              ko: 'Google Android VTS, 한국전력공사(KEPCO) 마이크로서비스, 한국콘텐츠진흥원(KOCCA) 평가 플랫폼, 현대오토에버 ERP 연동 등 구축',
              en: 'Delivered production systems for Google Android VTS, KEPCO microservices, KOCCA evaluation platforms, and Hyundai AutoEver ERP integrations.',
            ),
          ),
          FounderExperienceData(
            label: LocalizationService.pick(
              ko: '주요 기술 범위',
              en: 'Technical Range',
            ),
            detail: LocalizationService.pick(
              ko: 'Spring, Kotlin, Scala, Python, Angular, Appsmith, AWS, Terraform, GitHub Actions 기반 제품 개발 및 운영 자동화',
              en: 'Spring, Kotlin, Scala, Python, Angular, Appsmith, AWS, Terraform, and GitHub Actions across application and infrastructure delivery.',
            ),
          ),
        ],
        educationLabel: LocalizationService.pick(ko: '학력', en: 'Education'),
        education: LocalizationService.pick(
          ko: '퀸즐랜드 대학교 경제학 석사 · 안동대학교 행정학/정보통신공학 복수전공',
          en: 'Master of Economics, The University of Queensland · B.A. in Public Administration & B.E. in Information and Communication Engineering, Andong National University',
        ),
      );
}
