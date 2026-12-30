import '/modules/solutions/data/solutions_content.dart';

class SolutionsViewModel {
  List<SolutionEngineData> get engines => SolutionsContent.engines;

  List<SolutionAdoptionModeData> get adoptionModes =>
      SolutionsContent.adoptionModes;

  List<SolutionScenarioData> get scenarios => SolutionsContent.scenarios;

  List<SolutionTechSpecData> get techSpecs => SolutionsContent.techSpecs;

  List<SolutionRepoLinkData> get repositories => SolutionsContent.repositories;
}
