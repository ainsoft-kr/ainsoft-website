import 'package:flutter/material.dart';

import '/core/routing/route_manager.dart';
import 'app_shell_responsive.dart';
import 'widgets/app_shell_footer.dart';
import 'widgets/app_shell_header.dart';

class AppShellLayout extends StatefulWidget {
  const AppShellLayout({
    super.key,
    required this.currentRoute,
    required this.child,
  });

  final String currentRoute;
  final Widget child;

  @override
  State<AppShellLayout> createState() => _AppShellLayoutState();
}

class _AppShellLayoutState extends State<AppShellLayout> {
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void didUpdateWidget(covariant AppShellLayout oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.currentRoute == widget.currentRoute) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_scrollController.hasClients) return;
      _scrollController.jumpTo(0);
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  bool get _isFullBleedRoute =>
      widget.currentRoute == RouteManager.initialRoute ||
      widget.currentRoute == RouteManager.homeRoute ||
      widget.currentRoute == RouteManager.contactRoute;

  @override
  Widget build(BuildContext context) {
    final responsive = AppShellResponsive.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F2EA),
      body: SafeArea(
        child: PrimaryScrollController(
          controller: _scrollController,
          child: Column(
            children: [
              AppShellHeader(currentRoute: widget.currentRoute),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) => SingleChildScrollView(
                    controller: _scrollController,
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 160),
                            switchInCurve: Curves.easeOut,
                            switchOutCurve: Curves.easeOut,
                            transitionBuilder: (widget, animation) =>
                                FadeTransition(
                                  opacity: animation,
                                  child: widget,
                                ),
                            child: KeyedSubtree(
                              key: ValueKey(widget.currentRoute),
                              child: Padding(
                                padding: EdgeInsets.only(
                                  bottom: _isFullBleedRoute
                                      ? 0
                                      : (responsive.isMobile ? 20 : 28),
                                ),
                                child: widget.child,
                              ),
                            ),
                          ),
                          AppShellFooter(
                            responsive: responsive,
                            currentRoute: widget.currentRoute,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
