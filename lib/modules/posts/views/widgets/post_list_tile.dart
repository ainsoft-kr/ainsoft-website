import 'package:flutter/material.dart';

import '/core/routing/route_manager.dart';
import '/modules/locale/data/services/localization_service.dart';
import '/modules/posts/data/models/post_model.dart';
import '/shared/design/site_components.dart';

class PostListTile extends StatefulWidget {
  const PostListTile({super.key, required this.post});

  final PostModel post;

  @override
  State<PostListTile> createState() => _PostListTileState();
}

class _PostListTileState extends State<PostListTile> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    Localizations.maybeLocaleOf(context);
    final post = widget.post;

    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: Material(
        color: SiteColors.cream,
        elevation: 0,
        shadowColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: _hovered ? SiteColors.ink : SiteColors.line,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => RouteManager.toPost(post.slug),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    LanguageBadge(label: post.languageBadge),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        post.category,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: siteTextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: SiteColors.muted,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      post.date,
                      style: siteBrandTextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: SiteColors.muted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  post.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: siteTextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: SiteColors.ink,
                    height: 1.35,
                  ),
                ),
                if (post.excerpt.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  Text(
                    post.excerpt,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: siteTextStyle(
                      fontSize: 14,
                      color: SiteColors.muted,
                      height: 1.55,
                    ),
                  ),
                ],
                const Spacer(),
                const Divider(height: 24, color: SiteColors.line),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      LocalizationService.pick(
                        ko: '읽어보기 →',
                        en: 'Read post →',
                      ),
                      style: siteTextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: _hovered
                            ? SiteColors.ink2
                            : SiteColors.ink,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
