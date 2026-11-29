import '/modules/locale/data/services/localization_service.dart';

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

class RoleChangeData {
  const RoleChangeData({
    required this.role,
    required this.headline,
    required this.detail,
  });

  final String role;
  final String headline;
  final String detail;
}

class SolutionsContent {
  SolutionsContent._();

  static List<SolutionScenarioData> get scenarios {
    final productsCategory = LocalizationService.pick(
      ko: '제품',
      en: 'Products',
    );
    final aiServicesCategory = LocalizationService.pick(
      ko: 'AI 구축',
      en: 'AI Services',
    );

    return [
      SolutionScenarioData(
        who: LocalizationService.pick(
          ko: 'IT 운영 · 관제',
          en: 'IT Ops & Monitoring',
        ),
        category: productsCategory,
        title: LocalizationService.pick(
          ko: '새벽 장애 알림 대응',
          en: '3 AM Incident Response',
        ),
        before: LocalizationService.pick(
          ko: '당직자가 매뉴얼을 뒤지고, 담당자에게 연락해 직접 복구한 뒤 보고서를 따로 작성합니다.',
          en: 'On-call engineers search manuals, escalate by phone, run fixes manually, and write reports afterward.',
        ),
        after: LocalizationService.pick(
          ko: '관련 매뉴얼·유사 이력과 조치안이 함께 도착하고, 승인 한 번으로 복구와 채널 보고까지 끝납니다.',
          en: 'Relevant runbooks and a remediation plan arrive together — one approval executes and reports back.',
        ),
      ),
      SolutionScenarioData(
        who: LocalizationService.pick(
          ko: '서비스데스크 · 헬프데스크',
          en: 'Service & Help Desk',
        ),
        category: productsCategory,
        title: LocalizationService.pick(
          ko: '반복 티켓과 정책 예외 문의',
          en: 'Recurring Tickets & Policy Exceptions',
        ),
        before: LocalizationService.pick(
          ko: '단순 요청을 수동으로 분기하느라 시간이 밀리고, 복잡한 문의마다 사내 정책 문서를 찾아다닙니다.',
          en: 'Agents triage routine requests by hand and hunt through scattered policy docs for edge cases.',
        ),
        after: LocalizationService.pick(
          ko: '반복 요청은 워크플로우가 자동 처리하고, 예외 문의는 근거 문서를 바로 띄워 정확하게 답합니다.',
          en: 'Routine tickets route automatically while complex inquiries surface exact policy passages instantly.',
        ),
      ),
      SolutionScenarioData(
        who: LocalizationService.pick(
          ko: '사내 업무 포털 · 관리자',
          en: 'Internal Portals & Admin',
        ),
        category: productsCategory,
        title: LocalizationService.pick(
          ko: '권한별 매뉴얼·이력 조회',
          en: 'Permission-Aware Knowledge Lookup',
        ),
        before: LocalizationService.pick(
          ko: '운영 문서와 변경 이력이 여러 저장소에 흩어져 있어 담당자마다 구두로 물어보며 일합니다.',
          en: 'Procedures and change logs live across siloed folders, forcing teams to rely on tribal knowledge.',
        ),
        after: LocalizationService.pick(
          ko: '기존 포털 안에서 권한에 맞는 문서만 바로 검색하고, 필요한 작업 요청·승인까지 한 화면에서 이어집니다.',
          en: 'Teams search authorized documents inside existing portals and trigger follow-up approvals in place.',
        ),
      ),
      SolutionScenarioData(
        who: LocalizationService.pick(
          ko: '규제 산업 · 온프레미스',
          en: 'Regulated On-Premises',
        ),
        category: productsCategory,
        title: LocalizationService.pick(
          ko: '외부 반출 불가 환경의 자동화',
          en: 'Air-Gapped Operations Automation',
        ),
        before: LocalizationService.pick(
          ko: '보안 규정 때문에 클라우드 SaaS 자동화나 외부 AI 검색을 도입하지 못하고 수작업에 머뭅니다.',
          en: 'Strict compliance rules block cloud automation tools, leaving critical operations manual.',
        ),
        after: LocalizationService.pick(
          ko: '실행 엔진과 지식검색 모두 고객사 내부망과 기존 권한 통제 안에서 안전하게 동작합니다.',
          en: 'Both execution runners and knowledge retrieval stay inside your network under existing access controls.',
        ),
      ),
      SolutionScenarioData(
        who: LocalizationService.pick(
          ko: '제조 · 품질 검사',
          en: 'Manufacturing & QA',
        ),
        category: aiServicesCategory,
        title: LocalizationService.pick(
          ko: '매일 쌓이는 검사 이미지와 공정 리포트',
          en: 'Daily Inspection Imagery & Reports',
        ),
        before: LocalizationService.pick(
          ko: '검사자가 수천 장의 사진과 공정 문서를 눈으로 대조하느라 이상 패턴 파악이 늦어집니다.',
          en: 'Inspectors review thousands of photos and shift reports manually, delaying root-cause discovery.',
        ),
        after: LocalizationService.pick(
          ko: '멀티모달 AI가 이상 징후와 관련 기준 문서를 먼저 추려 근거와 함께 담당자에게 알립니다.',
          en: 'Multimodal AI flags anomalies alongside reference specs so engineers review only what matters.',
        ),
      ),
      SolutionScenarioData(
        who: LocalizationService.pick(
          ko: '현장 안전관제',
          en: 'Site Safety Monitoring',
        ),
        category: aiServicesCategory,
        title: LocalizationService.pick(
          ko: '작업 현장 영상과 설비 점검 확인',
          en: 'Safety Feeds & Equipment Checks',
        ),
        before: LocalizationService.pick(
          ko: '관제 인력이 여러 CCTV 화면과 점검 사진을 동시에 지켜보며 위험 순간을 놓칠 부담이 큽니다.',
          en: 'Operators monitor multiple camera feeds and inspection photos simultaneously with high alert fatigue.',
        ),
        after: LocalizationService.pick(
          ko: '현장 영상과 설비 이미지에서 위험 접근·외관 이상만 골라 요약과 함께 즉시 공유합니다.',
          en: 'Vision AI highlights proximity hazards and equipment anomalies with concise event summaries.',
        ),
      ),
    ];
  }

  static List<RoleChangeData> get roleChanges => [
        RoleChangeData(
          role: LocalizationService.pick(
            ko: '운영 담당자',
            en: 'Operations Lead',
          ),
          headline: LocalizationService.pick(
            ko: '반복 복구 대신 판단과 승인에 집중합니다',
            en: 'Focus on judgment and approval instead of manual fixes',
          ),
          detail: LocalizationService.pick(
            ko: '알림이 오면 근거 문서와 과거 처리 이력이 함께 정리되므로, 확인 후 승인 한 번으로 대응과 공유를 마무리할 수 있습니다.',
            en: 'Alerts arrive paired with runbooks and past outcomes, letting leads approve verified actions in seconds.',
          ),
        ),
        RoleChangeData(
          role: LocalizationService.pick(
            ko: '헬프데스크 담당자',
            en: 'Service Desk Specialist',
          ),
          headline: LocalizationService.pick(
            ko: '단순 분류는 맡기고 복잡한 문의 품질을 높입니다',
            en: 'Automate routine triage and raise complex answer quality',
          ),
          detail: LocalizationService.pick(
            ko: '반복 티켓은 정해진 흐름으로 자동 분기되고, 까다로운 문의는 최신 정책과 매뉴얼 근거를 바탕으로 일관되게 응대합니다.',
            en: 'Routine requests flow automatically while exceptions get grounded, consistent answers from internal policies.',
          ),
        ),
        RoleChangeData(
          role: LocalizationService.pick(
            ko: '보안·컴플라이언스 담당자',
            en: 'Security & Compliance Lead',
          ),
          headline: LocalizationService.pick(
            ko: '실행과 지식 접근을 모두 정책 통제 안에 둡니다',
            en: 'Keep both execution and knowledge access within policy',
          ),
          detail: LocalizationService.pick(
            ko: '내부망 실행 경계와 문서 권한 제어, 승인 이력이 그대로 남아 감사 대응과 보안 심사가 수월해집니다.',
            en: 'On-premises execution boundaries, document ACLs, and approval trails keep audits straightforward.',
          ),
        ),
      ];
}
