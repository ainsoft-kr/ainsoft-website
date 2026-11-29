/// Centralized API endpoint configuration.
abstract final class ApiConfig {
  /// 메일 발송 API 엔드포인트 (AWS Lambda Function URL, pulumi-iac `mailSenderEndpoint`).
  /// 요청 Origin(ain.ai.kr)으로 발신/수신 주소가 정해진다.
  static const String mailSenderUrl =
      'https://b5znlah2rtde7jfjwjogarmjg40vwtna.lambda-url.ap-northeast-2.on.aws/';
}
