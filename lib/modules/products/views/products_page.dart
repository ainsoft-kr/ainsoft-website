import 'package:flutter/material.dart';

import 'widgets/products_sections.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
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
        ProductsHeroSection(onJumpToTechSpecs: _scrollToDeveloperSection),
        const ProductsLineupSection(),
        const ProductsAdoptionSection(),
        ProductsDeveloperSection(key: _developerSectionKey),
        const ProductsClosingCtaSection(),
      ],
    );
  }
}
