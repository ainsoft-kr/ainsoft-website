import 'package:flutter/material.dart';
import 'package:flutter_modular/flutter_modular.dart';

import '/core/routing/route_manager.dart';
import '/modules/about/views/about_page.dart';
import '/modules/contact/views/contact_page.dart';
import '/modules/home/views/home_page.dart';
import '/modules/posts/views/post_detail_page.dart';
import '/modules/posts/views/posts_page.dart';
import '/modules/services/views/hive_service_page.dart';
import '/modules/services/views/onsai_service_page.dart';
import '/modules/services/views/services_page.dart';
import '/modules/solutions/views/solutions_page.dart';
import 'app_shell_layout.dart';

class AppShellPage extends StatelessWidget {
  const AppShellPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.routeState();
    final currentRoute = RouteManager.pathOf(state);
    return AppShellLayout(
      currentRoute: currentRoute,
      child: switch (currentRoute) {
        RouteManager.initialRoute || RouteManager.homeRoute => const HomePage(),
        RouteManager.aboutRoute => const AboutPage(),
        RouteManager.productsRoute ||
        RouteManager.solutionsRoute => const SolutionsPage(),
        RouteManager.servicesRoute => const ServicesPage(),
        RouteManager.onsaiServiceRoute => const OnsaiServicePage(),
        RouteManager.hiveServiceRoute => const HiveServicePage(),
        RouteManager.postsRoute => const PostsPage(),
        RouteManager.contactRoute => const ContactPage(),
        _ when currentRoute.startsWith('${RouteManager.postsRoute}/') =>
          PostDetailPage(slug: state['slug'] ?? ''),
        _ => const HomePage(),
      },
    );
  }
}
