import 'package:flutter/material.dart';
import 'package:flutter_smooth_markdown/flutter_smooth_markdown.dart';

import '/core/routing/route_manager.dart';
import '/shared/modules/app_shell/app_shell_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/posts/data/models/post_model.dart';
import '/modules/posts/data/services/post_service.dart';
import '/shared/design/site_components.dart';

class PostDetailPage extends StatefulWidget {
  const PostDetailPage({super.key, required this.slug, this.service});

  final String slug;
  final PostService? service;

  @override
  State<PostDetailPage> createState() => _PostDetailPageState();
}

class _PostDetailPageState extends State<PostDetailPage> {
  late PostService _service;
  late Future<PostModel> _postFuture;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? PostService();
    _postFuture = _service.fetchPostBySlug(widget.slug);
  }

  @override
  void didUpdateWidget(covariant PostDetailPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.service != widget.service) {
      _service = widget.service ?? PostService();
      _postFuture = _service.fetchPostBySlug(widget.slug);
    } else if (oldWidget.slug != widget.slug) {
      _postFuture = _service.fetchPostBySlug(widget.slug);
    }
  }

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final responsive = AppShellResponsive.of(context);

    return FutureBuilder<PostModel>(
      future: _postFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const PageSection(
            backgroundColor: SiteColors.surface,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 80),
              child: Center(
                child: CircularProgressIndicator(color: SiteColors.ink),
              ),
            ),
          );
        }

        if (snapshot.hasError || !snapshot.hasData) {
          return const PageSection(
            backgroundColor: SiteColors.surface,
            child: _PostNotFound(),
          );
        }

        final post = snapshot.data!;
        final uiLanguage = LocalizationService.locale.languageCode;
        final postLanguage =
            post.language.toLowerCase().startsWith('en') ? 'en' : 'ko';
        final showMismatchBanner = uiLanguage != postLanguage;

        return Column(
          children: [
            PageSection(
              backgroundColor: SiteColors.ink,
              isHero: true,
              compact: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextLinkArrow(
                    label: LocalizationService.pick(
                      ko: '← 모든 글',
                      en: '← All posts',
                    ),
                    onTap: RouteManager.toPosts,
                    color: SiteColors.onInk,
                  ),
                  const SizedBox(height: 24),
                  _PostHeader(post: post, responsive: responsive),
                ],
              ),
            ),
            PageSection(
              backgroundColor: SiteColors.surface,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (showMismatchBanner) ...[
                    _LanguageFallbackBanner(postLanguage: postLanguage),
                    const SizedBox(height: 24),
                  ],
                  SmoothMarkdown(
                    data: post.markdown,
                    selectable: true,
                    styleSheet: MarkdownStyleSheet.light(),
                  ),
                  const SizedBox(height: 32),
                  TextLinkArrow(
                    label: LocalizationService.pick(
                      ko: '← 글 목록으로 돌아가기',
                      en: '← Back to Blog',
                    ),
                    onTap: RouteManager.toPosts,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _PostHeader extends StatelessWidget {
  const _PostHeader({required this.post, required this.responsive});

  final PostModel post;
  final AppShellResponsive responsive;

  @override
  Widget build(BuildContext context) {
    final isKorean = LocalizationService.isKorean;
    final titleSize = responsive.isMobile ? 28.0 : 40.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 8,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            LanguageBadge(label: post.languageBadge),
            Text(
              post.category,
              style: siteTextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: SiteColors.onInkMuted,
              ),
            ),
            Text(
              '·',
              style: siteTextStyle(
                fontSize: 13,
                color: SiteColors.onInkMuted,
              ),
            ),
            Text(
              post.date,
              style: siteBrandTextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: SiteColors.onInkMuted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          post.title,
          style: siteTextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            color: SiteColors.onInk,
            height: isKorean ? 1.22 : 1.15,
            letterSpacing: -0.02 * titleSize,
          ),
        ),
        if (post.excerpt.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            post.excerpt,
            style: siteTextStyle(
              fontSize: 17,
              color: SiteColors.onInkMuted,
              height: isKorean ? 1.6 : 1.55,
            ),
          ),
        ],
      ],
    );
  }
}

class _LanguageFallbackBanner extends StatelessWidget {
  const _LanguageFallbackBanner({required this.postLanguage});

  final String postLanguage;

  @override
  Widget build(BuildContext context) {
    final message = postLanguage.startsWith('en')
        ? LocalizationService.pick(
            ko: '이 글은 영어로 작성되었습니다.',
            en: 'This post is written in English.',
          )
        : LocalizationService.pick(
            ko: '이 글은 한국어로 작성되었습니다.',
            en: 'This post is written in Korean.',
          );

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: SiteColors.sand,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: SiteColors.line),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.translate_rounded,
            size: 18,
            color: SiteColors.ink2,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: siteTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: SiteColors.ink2,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PostNotFound extends StatelessWidget {
  const _PostNotFound();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 64),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            children: [
              const Icon(
                Icons.article_outlined,
                size: 40,
                color: SiteColors.muted,
              ),
              const SizedBox(height: 16),
              Text(
                LocalizationService.pick(
                  ko: '글을 찾을 수 없습니다.',
                  en: 'Post not found.',
                ),
                textAlign: TextAlign.center,
                style: siteTextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: SiteColors.ink,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                LocalizationService.pick(
                  ko: '요청하신 글이 삭제되었거나 주소가 변경되었을 수 있습니다.',
                  en: 'The post you are looking for may have been moved or removed.',
                ),
                textAlign: TextAlign.center,
                style: siteTextStyle(
                  fontSize: 16,
                  color: SiteColors.muted,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: RouteManager.toPosts,
                style: FilledButton.styleFrom(
                  backgroundColor: SiteColors.ink,
                  foregroundColor: SiteColors.onInk,
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: siteTextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: SiteColors.onInk,
                  ),
                ),
                child: Text(
                  LocalizationService.pick(
                    ko: '글 목록으로 돌아가기',
                    en: 'Back to Blog',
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
