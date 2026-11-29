import 'dart:convert';

List<PostModel> postModelFromJson(List<dynamic> json) => json
    .map((item) => PostModel.fromJson(item as Map<String, dynamic>))
    .toList();

String postModelToJson(List<PostModel> data) =>
    json.encode(data.map((post) => post.toJson()).toList());

/// Metadata and rendered source for one Markdown post.
class PostModel {
  const PostModel({
    required this.slug,
    required this.title,
    required this.date,
    required this.category,
    required this.excerpt,
    required this.markdownPath,
    this.language = 'ko',
    this.markdown = '',
  });

  final String slug;
  final String title;
  final String date;
  final String category;
  final String excerpt;
  final String markdownPath;
  final String language;
  final String markdown;

  /// Short uppercase badge label matching DESIGN.md (`KR` / `EN`).
  String get languageBadge =>
      language.toLowerCase().startsWith('en') ? 'EN' : 'KR';

  factory PostModel.fromJson(Map<String, dynamic> json) {
    final rawLanguage = json['language']?.toString().trim().toLowerCase();
    return PostModel(
      slug: json['slug']?.toString() ?? '',
      title: json['title']?.toString() ?? 'Untitled post',
      date: json['date']?.toString() ?? '',
      category: json['category']?.toString() ?? 'Notes',
      excerpt: json['excerpt']?.toString() ?? '',
      markdownPath: json['markdownPath']?.toString() ?? '',
      language: (rawLanguage == null || rawLanguage.isEmpty)
          ? 'ko'
          : rawLanguage,
      markdown: json['markdown']?.toString() ?? '',
    );
  }

  PostModel copyWith({String? markdown, String? language}) => PostModel(
        slug: slug,
        title: title,
        date: date,
        category: category,
        excerpt: excerpt,
        markdownPath: markdownPath,
        language: language ?? this.language,
        markdown: markdown ?? this.markdown,
      );

  Map<String, dynamic> toJson() => {
        'slug': slug,
        'title': title,
        'date': date,
        'category': category,
        'excerpt': excerpt,
        'markdownPath': markdownPath,
        'language': language,
      };
}
