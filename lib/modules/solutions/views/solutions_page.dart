import 'package:flutter/material.dart';

import 'widgets/solutions_sections.dart';

class SolutionsPage extends StatefulWidget {
  const SolutionsPage({super.key});

  @override
  State<SolutionsPage> createState() => _SolutionsPageState();
}

class _SolutionsPageState extends State<SolutionsPage> {
  final GlobalKey _developerSectionKey = GlobalKey();

  void _scrollToDeveloperSection() {
    final targetContext = _developerSectionKey.currentContext;
    if (targetContext == null) return;
    Scrollable.ensureVisible(
      targetContext,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return Column(
      children: [
        SolutionsHeroSection(onJumpToTechSpecs: _scrollToDeveloperSection),
        const SolutionsCoreEnginesSection(),
        const SolutionsAdoptionAndScenariosSection(),
        SolutionsDeveloperSection(key: _developerSectionKey),
        const SolutionsClosingCtaSection(),
      ],
    );
  }
}
