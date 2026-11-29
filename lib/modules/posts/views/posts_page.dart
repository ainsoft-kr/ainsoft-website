import 'package:flutter/material.dart';

import '/modules/locale/data/services/localization_service.dart';
import '/modules/posts/data/models/post_model.dart';
import '/modules/posts/data/services/post_service.dart';
import '/modules/posts/views/widgets/posts_list_view.dart';
import '/shared/design/editorial_primitives.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key, this.service});

  final PostService? service;

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  late PostService _service;
  late Future<List<PostModel>> _postsFuture;

  @override
  void initState() {
    super.initState();
    _service = widget.service ?? PostService();
    _postsFuture = _service.fetchPosts();
  }

  @override
  void didUpdateWidget(covariant PostsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.service != widget.service) {
      _service = widget.service ?? PostService();
      _postsFuture = _service.fetchPosts();
    }
  }

  void _retry() {
    setState(() {
      _postsFuture = _service.fetchPosts();
    });
  }

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);

    return Column(
      children: [
        EditorialPageHero(
          eyebrow: LocalizationService.pick(ko: '기술 블로그', en: 'Blog'),
          title: LocalizationService.pick(
            ko: '작업의 맥락을 기록합니다',
            en: 'Engineering notes from the field',
          ),
          lead: LocalizationService.pick(
            ko: 'AI와 운영 자동화를 실제 현장에 연결하며 배운 것, 만든 것, 다시 질문하게 된 것들을 정리합니다.',
            en: 'Architecture notes, lessons learned, and field records from building ops automation and AI systems.',
          ),
          showContactCta: false,
        ),
        EditorialSectionBand(
          backgroundColor: EditorialColors.surface,
          child: FutureBuilder<List<PostModel>>(
            future: _postsFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 64),
                  child: Center(
                    child: CircularProgressIndicator(
                      color: EditorialColors.ink,
                    ),
                  ),
                );
              }

              if (snapshot.hasError) {
                return _PostsStatusMessage(
                  title: LocalizationService.pick(
                    ko: '글 목록을 불러오지 못했습니다.',
                    en: 'Could not load posts.',
                  ),
                  body: LocalizationService.pick(
                    ko: '잠시 후 다시 시도해 주세요.',
                    en: 'Please try again in a moment.',
                  ),
                  actionLabel: LocalizationService.pick(
                    ko: '다시 시도',
                    en: 'Try again',
                  ),
                  onAction: _retry,
                );
              }

              final posts = snapshot.data ?? const <PostModel>[];
              if (posts.isEmpty) {
                return _PostsStatusMessage(
                  title: LocalizationService.pick(
                    ko: '아직 등록된 글이 없습니다.',
                    en: 'No posts published yet.',
                  ),
                  body: LocalizationService.pick(
                    ko: '새로운 기술 노트가 준비되면 이곳에 공유하겠습니다.',
                    en: 'Check back soon for new engineering notes.',
                  ),
                );
              }

              return PostsListView(posts: posts);
            },
          ),
        ),
      ],
    );
  }
}

class _PostsStatusMessage extends StatelessWidget {
  const _PostsStatusMessage({
    required this.title,
    required this.body,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String body;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: Column(
            children: [
              Text(
                title,
                textAlign: TextAlign.center,
                style: editorialTextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: EditorialColors.ink,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                body,
                textAlign: TextAlign.center,
                style: editorialTextStyle(
                  fontSize: 16,
                  color: EditorialColors.muted,
                  height: 1.6,
                ),
              ),
              if (actionLabel != null && onAction != null) ...[
                const SizedBox(height: 24),
                OutlinedButton(
                  onPressed: onAction,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: EditorialColors.ink,
                    side: const BorderSide(color: EditorialColors.ink),
                    elevation: 0,
                    shadowColor: Colors.transparent,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    textStyle: editorialTextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: EditorialColors.ink,
                    ),
                  ),
                  child: Text(actionLabel!),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
