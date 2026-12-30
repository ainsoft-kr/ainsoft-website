import 'package:flutter/material.dart';

import 'widgets/services_sections.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    return const Column(
      children: [
        ServicesHeroSection(),
        ServicesLineupSection(),
        ServicesPrinciplesSection(),
        ServicesClosingCtaSection(),
      ],
    );
  }
}
