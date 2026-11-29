class ContactContent {
  ContactContent._();

  static const String directEmail = 'admin@ain.ai.kr';
  static const String directPhone = '+82 10-2146-0818';

  /// 문의 유형 (서버의 INQUIRY_TYPES와 동일해야 함)
  static const List<String> inquiryTypes = [
    '도입 상담',
    'PoC / Demo',
    'Partnership',
    '기타',
  ];

  static String inquiryTypeLabel(
    String canonicalType, {
    required bool isKorean,
  }) {
    if (isKorean) {
      return switch (canonicalType) {
        'Partnership' => '파트너십',
        _ => canonicalType,
      };
    }

    return switch (canonicalType) {
      '도입 상담' => 'Adoption Inquiry',
      'PoC / Demo' => 'PoC / Demo',
      'Partnership' => 'Partnership',
      '기타' => 'Other',
      _ => canonicalType,
    };
  }

  static const String privacyNotice =
      '수집 항목: 이름, 회사명, 이메일, 연락처, 문의 내용 · 이용 목적: 문의 확인 및 답변 · 보유 기간: 문의 처리 완료 후 1년';

  static String privacyNoticeFor({required bool isKorean}) {
    if (isKorean) return privacyNotice;
    return 'Collected: name, company, email, phone, message · Purpose: reviewing and replying to your inquiry · Retention: 1 year after inquiry completion';
  }
}
