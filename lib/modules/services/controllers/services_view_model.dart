import '/modules/services/data/services_content.dart';

class ServicesViewModel {
  List<ServiceDeliverableData> get coreDeliverables =>
      ServicesContent.coreDeliverables;

  List<ExtendedServiceAreaData> get extendedAreas =>
      ServicesContent.extendedAreas;

  List<ServiceTechStackData> get techStacks => ServicesContent.techStacks;

  List<ServiceRepoLinkData> get repositories => ServicesContent.repositories;
}
