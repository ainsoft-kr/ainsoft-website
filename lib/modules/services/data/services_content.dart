import '/modules/locale/data/services/localization_service.dart';

class ServiceDeliverableData {
  const ServiceDeliverableData({
    required this.number,
    required this.title,
    required this.summary,
    required this.useCases,
  });

  final String number;
  final String title;
  final String summary;
  final List<String> useCases;
}

class ExtendedServiceAreaData {
  const ExtendedServiceAreaData({
    required this.title,
    required this.note,
  });

  final String title;
  final String note;
}

class ServiceTechStackData {
  const ServiceTechStackData({
    required this.title,
    required this.summary,
    required this.points,
  });

  final String title;
  final String summary;
  final List<String> points;
}

class ServiceRepoLinkData {
  const ServiceRepoLinkData({
    required this.label,
    required this.subtitle,
    required this.url,
  });

  final String label;
  final String subtitle;
  final String url;
}

class ServicesContent {
  ServicesContent._();

  static List<ServiceDeliverableData> get coreDeliverables => [
        ServiceDeliverableData(
          number: '01',
          title: LocalizationService.pick(
            ko: '문서·도면 이해 AI',
            en: 'Document & Drawing AI',
          ),
          summary: LocalizationService.pick(
            ko: '스캔 문서, 검사 리포트, 작업 지시서, 기술 표와 도면을 읽고 근거와 함께 답하는 사내 지식 서비스를 구축합니다.',
            en: 'Turn scanned manuals, inspection reports, tables, and technical drawings into verifiable Q&A systems.',
          ),
          useCases: [
            LocalizationService.pick(
              ko: '법률·기술 문서 및 검사 리포트 질의응답',
              en: 'Technical manual, legal, and inspection report Q&A',
            ),
            LocalizationService.pick(
              ko: '표·도면·작업지시서 자동 요약과 핵심 항목 추출',
              en: 'Automated table, chart, and work-order extraction',
            ),
          ],
        ),
        ServiceDeliverableData(
          number: '02',
          title: LocalizationService.pick(
            ko: '현장 안전·공정 시각지능',
            en: 'Safety & Process Vision AI',
          ),
          summary: LocalizationService.pick(
            ko: '안전관제 카메라와 설비 점검 이미지·영상을 분석해 위험 상황과 공정 이상 징후를 빠르게 알립니다.',
            en: 'Analyze safety feeds and inspection imagery to surface hazards and process anomalies early.',
          ),
          useCases: [
            LocalizationService.pick(
              ko: '안전관제 위험 장면 식별 및 이벤트 요약',
              en: 'Safety hazard detection and incident frame summaries',
            ),
            LocalizationService.pick(
              ko: '설비 점검, 표면 처리 지점 분석, QR 자동 분류',
              en: 'Equipment checks, surface inspection, and QR sorting',
            ),
          ],
        ),
        ServiceDeliverableData(
          number: '03',
          title: LocalizationService.pick(
            ko: '사내 온프레미스 LLM',
            en: 'On-Premises Enterprise LLM',
          ),
          summary: LocalizationService.pick(
            ko: '데이터를 외부로 내보내지 않고 사내 서버나 엣지 환경에서 안전하게 동작하는 전용 LLM과 RAG 백엔드를 구축합니다.',
            en: 'Deploy private LLMs and RAG backends on your own servers or edge hardware without external data egress.',
          ),
          useCases: [
            LocalizationService.pick(
              ko: '사내 문서 기반 AI 어시스턴트와 다중 사용자 API 서빙',
              en: 'Private internal assistants and multi-user inference APIs',
            ),
            LocalizationService.pick(
              ko: 'GPU가 제한된 현장 단말·오프라인 환경용 경량 추론',
              en: 'Lightweight inference for constrained or air-gapped sites',
            ),
          ],
        ),
      ];

  static List<ExtendedServiceAreaData> get extendedAreas => [
        ExtendedServiceAreaData(
          title: LocalizationService.pick(
            ko: '원격 계측·정밀 측정 연계',
            en: 'Precision Measurement Integration',
          ),
          note: LocalizationService.pick(
            ko: '보정 카메라·깊이 센서·계측 장비와 결합해 측정 화면 해석과 리포트 생성을 보조합니다.',
            en: 'Pairs calibrated sensors or vision rigs with AI-assisted interpretation and reporting.',
          ),
        ),
        ExtendedServiceAreaData(
          title: LocalizationService.pick(
            ko: '열 관리·공정 제어 보조',
            en: 'Thermal & Process Control Assistance',
          ),
          note: LocalizationService.pick(
            ko: '열화상 이미지와 작업 문서를 함께 해석해 기존 PLC·MES 운영 판단을 지원합니다.',
            en: 'Interprets thermal imagery alongside operating procedures to assist PLC/MES teams.',
          ),
        ),
        ExtendedServiceAreaData(
          title: LocalizationService.pick(
            ko: '공정 흐름·체류시간 분석',
            en: 'Process Flow & Dwell-Time Analytics',
          ),
          note: LocalizationService.pick(
            ko: '현장 장면 요약과 공정 이벤트 로그·시계열 파이프라인을 결합해 병목 구간을 찾습니다.',
            en: 'Combines scene summaries with event logs and time-series data to pinpoint bottlenecks.',
          ),
        ),
        ExtendedServiceAreaData(
          title: LocalizationService.pick(
            ko: 'AR 작업지원·가상 제작 보조',
            en: 'AR Work Guidance & Digital Assembly',
          ),
          note: LocalizationService.pick(
            ko: '3D·CAD 기반 작업 가이드 환경에서 장비 화면 인식과 단계별 현장 질의응답을 담당합니다.',
            en: 'Adds equipment screen recognition and step-by-step Q&A to 3D/CAD work guides.',
          ),
        ),
        ExtendedServiceAreaData(
          title: LocalizationService.pick(
            ko: '음성·영상 복합 위험 알림',
            en: 'Audio-Visual Hazard Alerting',
          ),
          note: LocalizationService.pick(
            ko: '음성 인식·현장 소음 분석 모델과 시각지능을 결합해 복합 사고 위험을 감지합니다.',
            en: 'Combines ASR/audio analysis with video understanding for multi-signal hazard alerts.',
          ),
        ),
      ];

  static List<ServiceTechStackData> get techStacks => [
        ServiceTechStackData(
          title: 'InternVL',
          summary: LocalizationService.pick(
            ko: '문서·표·이미지·영상을 함께 이해하는 멀티모달 기반 스택',
            en: 'Multimodal foundation for documents, charts, images, and video',
          ),
          points: [
            LocalizationService.pick(
              ko: 'OCR, DocVQA, ChartQA, InfoVQA에 강해 스캔 문서·검사표·기술 도면 해석에 적합',
              en: 'Strong OCR, DocVQA, ChartQA, and InfoVQA performance for scanned reports and drawings',
            ),
            LocalizationService.pick(
              ko: 'Single-image, multi-image, video 입력을 모두 지원해 안전관제·설비 점검 장면 해석 가능',
              en: 'Supports single-image, multi-image, and video streams for safety and equipment inspection',
            ),
            LocalizationService.pick(
              ko: '멀티모달 이해(InternVL) + 근거 검색(Ainsoft RAG) + 실행 자동화(AISOpsFlow)로 확장',
              en: 'Integrates cleanly with Ainsoft RAG for retrieval and AISOpsFlow for automated actions',
            ),
          ],
        ),
        ServiceTechStackData(
          title: LocalizationService.pick(
            ko: '온프레미스 LLM 서빙 스택',
            en: 'On-Premises LLM Serving Stack',
          ),
          summary: LocalizationService.pick(
            ko: 'PoC부터 고성능 다중 서빙, CPU·엣지 경량 추론까지 환경별 최적화',
            en: 'Right-sized runtimes from rapid PoC to high-throughput and CPU/edge inference',
          ),
          points: [
            LocalizationService.pick(
              ko: 'Ollama: 사내 서버·로컬 환경에서 빠르게 PoC와 내부 챗봇을 시작하는 경량 배포',
              en: 'Ollama: rapid local and internal server deployment for PoCs and internal assistants',
            ),
            LocalizationService.pick(
              ko: 'vLLM: 높은 동시 처리량과 안정적인 API 응답이 필요한 사내 LLM·RAG 백엔드 서빙',
              en: 'vLLM: high-throughput serving for multi-user internal LLM APIs and RAG backends',
            ),
            LocalizationService.pick(
              ko: 'BitNet · llama.cpp: 저전력 경량 모델 실험과 GPU 제한·오프라인 엣지 단말 추론',
              en: 'BitNet & llama.cpp: efficient low-bit experimentation and CPU/edge offline inference',
            ),
          ],
        ),
      ];

  static List<ServiceRepoLinkData> get repositories => [
        ServiceRepoLinkData(
          label: 'ollama/ollama',
          subtitle: LocalizationService.pick(
            ko: '로컬·사내 LLM 빠른 배포',
            en: 'Local & internal LLM runtime',
          ),
          url: 'https://github.com/ollama/ollama',
        ),
        ServiceRepoLinkData(
          label: 'vllm-project/vllm',
          subtitle: LocalizationService.pick(
            ko: '고성능 다중 사용자 LLM 서빙',
            en: 'High-throughput LLM serving',
          ),
          url: 'https://github.com/vllm-project/vllm',
        ),
        ServiceRepoLinkData(
          label: 'microsoft/BitNet',
          subtitle: LocalizationService.pick(
            ko: '저전력·경량 LLM 추론 프레임워크',
            en: 'Low-bit efficient LLM inference',
          ),
          url: 'https://github.com/microsoft/BitNet',
        ),
        ServiceRepoLinkData(
          label: 'ggml-org/llama.cpp',
          subtitle: LocalizationService.pick(
            ko: '온프레미스·CPU·엣지 추론 엔진',
            en: 'On-prem, CPU & edge inference engine',
          ),
          url: 'https://github.com/ggml-org/llama.cpp',
        ),
      ];
}
