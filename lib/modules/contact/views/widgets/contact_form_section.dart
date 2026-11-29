import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '/modules/contact/controllers/contact_view_model.dart';
import '/modules/contact/data/contact_content.dart';
import '/modules/contact/data/models/contact_inquiry.dart';
import '/modules/contact/data/services/contact_service.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/shared/design/app_font_config.dart';

const _ink = Color(0xFF0F2A2B);
const _accent = Color(0xFFC86E42);
const _muted = Color(0xFF536D6D);
const _cream = Color(0xFFF7F2EA);
const _line = Color(0x140F2A2B);
const _shadow = Color(0x140F2A2B);

class ContactFormSection extends StatefulWidget {
  const ContactFormSection({super.key, this.viewModel});

  final ContactViewModel? viewModel;

  @override
  State<ContactFormSection> createState() => _ContactFormSectionState();
}

class _ContactFormSectionState extends State<ContactFormSection> {
  late final ContactViewModel _controller =
      widget.viewModel ?? ContactViewModel();

  final _formKey = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _company = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _message = TextEditingController();

  late String _type = _controller.inquiryTypes.first;
  bool _privacyConsent = false;
  bool _consentError = false;
  bool _hasValidated = false;
  bool? _lastIsKorean;
  bool _submitting = false;
  bool _submitted = false;
  String? _errorCode;

  static final _emailRegex = RegExp(r'^[^\s@<>"]+@[^\s@<>"]+\.[^\s@<>"]+$');

  @override
  void dispose() {
    for (final c in [_name, _company, _email, _phone, _message]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _submit() async {
    _hasValidated = true;
    final valid = _formKey.currentState!.validate();
    setState(() {
      _consentError = !_privacyConsent;
      _errorCode = null;
    });
    if (!valid || !_privacyConsent) return;

    setState(() => _submitting = true);
    try {
      await _controller.submitInquiry(
        ContactInquiry(
          name: _name.text,
          company: _company.text,
          email: _email.text,
          phone: _phone.text,
          type: _type,
          message: _message.text,
          privacyConsent: _privacyConsent,
        ),
      );
      if (!mounted) return;
      setState(() => _submitted = true);
    } on ContactSubmitException catch (e) {
      if (!mounted) return;
      setState(() => _errorCode = e.code);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  String _messageFor(String code) {
    final fallbackKo =
        ' 급한 문의는 ${ContactContent.directEmail} 로 직접 보내주세요.';
    final fallbackEn =
        ' You can also email us directly at ${ContactContent.directEmail}.';

    return switch (code) {
      'network_error' => LocalizationService.pick(
        ko: '네트워크 오류로 전송하지 못했습니다. 잠시 후 다시 시도해 주세요.$fallbackKo',
        en: 'Could not send due to a network error. Please try again.$fallbackEn',
      ),
      'email_invalid' => LocalizationService.pick(
        ko: '이메일 주소를 다시 확인해 주세요.$fallbackKo',
        en: 'Please check your email address and try again.$fallbackEn',
      ),
      _ => LocalizationService.pick(
        ko: '문의를 전송하지 못했습니다. 잠시 후 다시 시도해 주세요.$fallbackKo',
        en: 'We could not submit your inquiry. Please try again.$fallbackEn',
      ),
    };
  }

  void _reset() {
    _formKey.currentState?.reset();
    for (final c in [_name, _company, _email, _phone, _message]) {
      c.clear();
    }
    setState(() {
      _type = _controller.inquiryTypes.first;
      _privacyConsent = false;
      _consentError = false;
      _hasValidated = false;
      _submitted = false;
      _errorCode = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final isKorean = LocalizationService.isKorean;
    if (_lastIsKorean != null && _lastIsKorean != isKorean && _hasValidated) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _formKey.currentState?.validate();
      });
    }
    _lastIsKorean = isKorean;
    return _submitted ? _buildSuccess(context) : _buildForm(context);
  }

  Widget _buildSuccess(BuildContext context) {
    final responsive = AppShellResponsive.of(context);
    final email = _email.text.trim();

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(responsive.isMobile ? 22 : 32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(responsive.isMobile ? 24 : 32),
        border: Border.all(color: _line),
        boxShadow: const [
          BoxShadow(
            color: _shadow,
            blurRadius: 30,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.check_circle_outline, color: _ink, size: 36),
          const SizedBox(height: 12),
          Text(
            LocalizationService.pick(
              ko: '문의가 접수되었습니다.',
              en: 'Your inquiry has been received.',
            ),
            style: _textStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: _ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            LocalizationService.pick(
              ko: '확인 후 1영업일 이내에 $email 으로 답변드리겠습니다.',
              en: 'We will review your message and reply to $email within 1 business day.',
            ),
            style: _bodyStyle(),
          ),
          const SizedBox(height: 24),
          OutlinedButton(
            onPressed: _reset,
            style: OutlinedButton.styleFrom(
              foregroundColor: _ink,
              side: const BorderSide(color: _ink),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              LocalizationService.pick(
                ko: '새 문의 작성',
                en: 'Send another inquiry',
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildForm(BuildContext context) {
    final responsive = AppShellResponsive.of(context);
    final isKorean = LocalizationService.isKorean;
    final gap = responsive.isMobile ? 14.0 : 16.0;

    return Form(
      key: _formKey,
      child: Container(
        padding: EdgeInsets.all(responsive.isMobile ? 22 : 32),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(responsive.isMobile ? 24 : 32),
          border: Border.all(color: _line),
          boxShadow: const [
            BoxShadow(
              color: _shadow,
              blurRadius: 30,
              offset: Offset(0, 16),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              LocalizationService.pick(ko: '문의 유형 *', en: 'Inquiry Type *'),
              style: _labelStyle(),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final type in _controller.inquiryTypes)
                  _InquiryTypeButton(
                    label: ContactContent.inquiryTypeLabel(
                      type,
                      isKorean: isKorean,
                    ),
                    selected: _type == type,
                    onTap: _submitting
                        ? null
                        : () => setState(() => _type = type),
                  ),
              ],
            ),
            SizedBox(height: gap + 4),
            _FieldRow(
              stacked: responsive.isMobile,
              gap: gap,
              children: [
                _field(
                  controller: _name,
                  label: LocalizationService.pick(ko: '이름 *', en: 'Name *'),
                  maxLength: 100,
                  validator: (v) => (v == null || v.trim().isEmpty)
                      ? LocalizationService.pick(
                          ko: '이름을 입력해 주세요.',
                          en: 'Please enter your name.',
                        )
                      : null,
                ),
                _field(
                  controller: _company,
                  label: LocalizationService.pick(ko: '회사명', en: 'Company'),
                  maxLength: 200,
                ),
              ],
            ),
            SizedBox(height: gap),
            _FieldRow(
              stacked: responsive.isMobile,
              gap: gap,
              children: [
                _field(
                  controller: _email,
                  label: LocalizationService.pick(ko: '이메일 *', en: 'Email *'),
                  maxLength: 254,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    final value = v?.trim() ?? '';
                    if (value.isEmpty) {
                      return LocalizationService.pick(
                        ko: '이메일을 입력해 주세요.',
                        en: 'Please enter your email.',
                      );
                    }
                    if (!_emailRegex.hasMatch(value)) {
                      return LocalizationService.pick(
                        ko: '올바른 이메일 주소를 입력해 주세요.',
                        en: 'Please enter a valid email address.',
                      );
                    }
                    return null;
                  },
                ),
                _field(
                  controller: _phone,
                  label: LocalizationService.pick(ko: '연락처', en: 'Phone'),
                  maxLength: 40,
                  keyboardType: TextInputType.phone,
                ),
              ],
            ),
            SizedBox(height: gap + 4),
            _field(
              controller: _message,
              label: LocalizationService.pick(ko: '문의 내용 *', en: 'Message *'),
              hint: LocalizationService.pick(
                ko: '적용하려는 업무 흐름, 현재 운영 환경, 희망 일정을 함께 적어주시면 더 빠르게 안내드릴 수 있습니다.',
                en: 'Share your target workflow, current environment, and desired timeline so we can give a concrete reply.',
              ),
              maxLength: 5000,
              maxLines: 6,
              validator: (v) => (v == null || v.trim().isEmpty)
                  ? LocalizationService.pick(
                      ko: '문의 내용을 입력해 주세요.',
                      en: 'Please enter your inquiry details.',
                    )
                  : null,
            ),
            SizedBox(height: gap),
            _buildConsent(isKorean),
            if (_errorCode != null) ...[
              SizedBox(height: gap),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Theme.of(
                    context,
                  ).colorScheme.error.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SelectableText(
                  _messageFor(_errorCode!),
                  style: _textStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Theme.of(context).colorScheme.error,
                    height: 1.5,
                  ),
                ),
              ),
            ],
            SizedBox(height: gap + 6),
            Align(
              alignment: Alignment.centerLeft,
              child: SizedBox(
                width: responsive.isMobile ? double.infinity : null,
                child: FilledButton(
                  onPressed: _submitting ? null : _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: _accent,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textStyle: _textStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                  child: _submitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          LocalizationService.pick(
                            ko: '문의 보내기',
                            en: 'Send Inquiry',
                          ),
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConsent(bool isKorean) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => setState(() {
            _privacyConsent = !_privacyConsent;
            if (_privacyConsent) _consentError = false;
          }),
          borderRadius: BorderRadius.circular(6),
          child: Row(
            children: [
              Checkbox(
                value: _privacyConsent,
                activeColor: _ink,
                onChanged: (v) => setState(() {
                  _privacyConsent = v ?? false;
                  if (_privacyConsent) _consentError = false;
                }),
              ),
              Expanded(
                child: Text(
                  LocalizationService.pick(
                    ko: '개인정보 수집 및 이용에 동의합니다. *',
                    en: 'I agree to the collection and use of personal information. *',
                  ),
                  style: _labelStyle(),
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 12),
          child: Text(
            ContactContent.privacyNoticeFor(isKorean: isKorean),
            style: _bodyStyle().copyWith(fontSize: 12),
          ),
        ),
        if (_consentError)
          Padding(
            padding: const EdgeInsets.only(left: 12, top: 6),
            child: Text(
              LocalizationService.pick(
                ko: '개인정보 수집 및 이용에 동의해 주세요.',
                en: 'Please agree to the privacy notice before submitting.',
              ),
              style: _textStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.error,
              ),
            ),
          ),
      ],
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    String? hint,
    int maxLines = 1,
    int? maxLength,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      maxLength: maxLength,
      keyboardType: maxLines > 1 ? TextInputType.multiline : keyboardType,
      validator: validator,
      enabled: !_submitting,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        hintMaxLines: 3,
        alignLabelWithHint: maxLines > 1,
        counterText: '',
        filled: true,
        fillColor: _cream,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _line),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _line),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: const BorderSide(color: _ink, width: 1.5),
        ),
      ),
    );
  }

  TextStyle _textStyle({
    required double fontSize,
    FontWeight fontWeight = FontWeight.w400,
    Color color = _ink,
    double? height,
  }) {
    if (LocalizationService.isKorean) {
      return TextStyle(
        fontFamily: 'Noto Sans KR',
        fontFamilyFallback: appFontFallback,
        fontSize: fontSize,
        fontWeight: fontWeight,
        color: color,
        height: height,
      );
    }
    return GoogleFonts.dmSans(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    ).copyWith(fontFamilyFallback: appFontFallback);
  }

  TextStyle _labelStyle() => _textStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: _ink,
  );

  TextStyle _bodyStyle() => _textStyle(
    fontSize: 15,
    color: _muted,
    height: 1.6,
  );
}

class _InquiryTypeButton extends StatelessWidget {
  const _InquiryTypeButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    final style = isKorean
        ? TextStyle(
            fontFamily: 'Noto Sans KR',
            fontFamilyFallback: appFontFallback,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : _ink,
          )
        : GoogleFonts.dmSans(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: selected ? Colors.white : _ink,
          ).copyWith(fontFamilyFallback: appFontFallback);

    return Semantics(
      button: true,
      selected: selected,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? _ink : _cream,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: selected ? _ink : _line),
          ),
          child: Text(label, style: style),
        ),
      ),
    );
  }
}

/// 모바일에서는 세로로, 그 외에는 가로 2열로 배치
class _FieldRow extends StatelessWidget {
  const _FieldRow({
    required this.stacked,
    required this.gap,
    required this.children,
  });

  final bool stacked;
  final double gap;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (stacked) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) SizedBox(height: gap),
            children[i],
          ],
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0) SizedBox(width: gap),
          Expanded(child: children[i]),
        ],
      ],
    );
  }
}
