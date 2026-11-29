import '/modules/contact/data/contact_content.dart';
import '/modules/contact/data/models/contact_inquiry.dart';
import '/modules/contact/data/services/contact_service.dart';

class ContactViewModel {
  ContactViewModel({ContactService? service})
    : _service = service ?? ContactService();

  final ContactService _service;

  List<String> get inquiryTypes => ContactContent.inquiryTypes;

  Future<void> submitInquiry(ContactInquiry inquiry) =>
      _service.submit(inquiry);
}
