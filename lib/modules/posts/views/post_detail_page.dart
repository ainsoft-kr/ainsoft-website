import 'package:flutter/material.dart';
import 'package:flutter_smooth_markdown/flutter_smooth_markdown.dart';

import '/core/routing/route_manager.dart';
import '/modules/home/widgets/corporate_responsive.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/posts/data/models/post_model.dart';
import '/modules/posts/data/services/post_service.dart';
import '/shared/design/editorial_primitives.dart';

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
    final responsive = CorporateResponsive.of(context);

    return EditorialSectionBand(
      backgroundColor: Colors.transparent,
      isHero: true,
      child: FutureBuilder<PostModel>(
        future: _postFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 80),
              child: Center(
                child: CircularProgressIndicator(color: EditorialColors.ink),
              ),
            );
          }

          if (snapshot.hasError || !snapshot.hasData) {
            return const _PostNotFound();
          }

          final post = snapshot.data!;
          final uiLanguage = LocalizationService.locale.languageCode;
          final postLanguage =
              post.language.toLowerCase().startsWith('en') ? 'en' : 'ko';
          final showMismatchBanner = uiLanguage != postLanguage;

          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 820),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  EditorialLinkArrow(
                    label: LocalizationService.pick(
                      ko: '← 모든 글',
                      en: '← All posts',
                    ),
                    onTap: RouteManager.toPosts,
                  ),
                  const SizedBox(height: 28),
                  _PostHeader(post: post, responsive: responsive),
                  if (showMismatchBanner) ...[
                    const SizedBox(height: 24),
                    _LanguageFallbackBanner(postLanguage: postLanguage),
                  ],
                  const SizedBox(height: 28),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.all(responsive.isMobile ? 20 : 40),
                    decoration: BoxDecoration(
                      color: EditorialColors.surface,
                      borderRadius: BorderRadius.circular(
                        responsive.isMobile ? 24 : 32,
                      ),
                      border: Border.all(color: EditorialColors.line),
                      boxShadow: const [
                        BoxShadow(
                          color: EditorialColors.shadow,
                          blurRadius: 30,
                          offset: Offset(0, 16),
                        ),
                      ],
                    ),
                    child: SmoothMarkdown(
                      data: post.markdown,
                      selectable: true,
                      styleSheet: MarkdownStyleSheet.light(),
                    ),
                  ),
                  const SizedBox(height: 32),
                  EditorialLinkArrow(
                    label: LocalizationService.pick(
                      ko: '← 글 목록으로 돌아가기',
                      en: '← Back to Blog',
                    ),
                    onTap: RouteManager.toPosts,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PostHeader extends StatelessWidget {
  const _PostHeader({required this.post, required this.responsive});

  final PostModel post;
  final CorporateResponsive responsive;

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
            EditorialLanguageBadge(label: post.languageBadge),
            Text(
              post.category,
              style: editorialTextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: EditorialColors.muted,
              ),
            ),
            Text(
              '·',
              style: editorialTextStyle(
                fontSize: 13,
                color: EditorialColors.muted,
              ),
            ),
            Text(
              post.date,
              style: editorialProductNameStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: EditorialColors.muted,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Text(
          post.title,
          style: editorialTextStyle(
            fontSize: titleSize,
            fontWeight: FontWeight.w800,
            color: EditorialColors.ink,
            height: isKorean ? 1.22 : 1.15,
            letterSpacing: -0.02 * titleSize,
          ),
        ),
        if (post.excerpt.isNotEmpty) ...[
          const SizedBox(height: 14),
          Text(
            post.excerpt,
            style: editorialTextStyle(
              fontSize: 17,
              color: EditorialColors.ink2,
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
        color: EditorialColors.sand,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: EditorialColors.line),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.translate_rounded,
            size: 18,
            color: EditorialColors.ink2,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: editorialTextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: EditorialColors.ink2,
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
                color: EditorialColors.muted,
              ),
              const SizedBox(height: 16),
              Text(
                LocalizationService.pick(
                  ko: '글을 찾을 수 없습니다.',
                  en: 'Post not found.',
                ),
                textAlign: TextAlign.center,
                style: editorialTextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: EditorialColors.ink,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                LocalizationService.pick(
                  ko: '요청하신 글이 삭제되었거나 주소가 변경되었을 수 있습니다.',
                  en: 'The post you are looking for may have been moved or removed.',
                ),
                textAlign: TextAlign.center,
                style: editorialTextStyle(
                  fontSize: 16,
                  color: EditorialColors.muted,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: RouteManager.toPosts,
                style: FilledButton.styleFrom(
                  backgroundColor: EditorialColors.ink,
                  foregroundColor: EditorialColors.onInk,
                  elevation: 0,
                  shadowColor: Colors.transparent,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  textStyle: editorialTextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: EditorialColors.onInk,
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
