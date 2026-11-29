import '/modules/solutions/data/solutions_content.dart';

class SolutionsViewModel {
  List<SolutionScenarioData> get scenarios => SolutionsContent.scenarios;

  List<RoleChangeData> get roleChanges => SolutionsContent.roleChanges;
}
