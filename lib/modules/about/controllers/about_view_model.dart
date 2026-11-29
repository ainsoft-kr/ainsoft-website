import '/modules/about/data/about_content.dart';

class AboutViewModel {
  List<WayOfWorkingData> get waysOfWorking => AboutContent.waysOfWorking;

  FounderProfileData get founderProfile => AboutContent.founderProfile;
}
