import '/modules/services/data/services_content.dart';

class ServicesViewModel {
  List<LiveServiceItemData> get services => ServicesContent.services;

  List<ServicePrincipleData> get principles => ServicesContent.principles;
}
