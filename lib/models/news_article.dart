import 'package:json_annotation/json_annotation.dart';

part 'news_article.g.dart';

@JsonSerializable()
class NewsArticle {
  final String? title;

  @JsonKey(name: 'urlToImage')
  final String? imageUrl;

  @JsonKey(fromJson: _sourceNameFromJson)
  final String? sourceName;

  NewsArticle({this.title, this.imageUrl, this.sourceName});

  factory NewsArticle.fromJson(Map<String, dynamic> json) =>
      _$NewsArticleFromJson(json);

  Map<String, dynamic> toJson() => _$NewsArticleToJson(this);

  static String? _sourceNameFromJson(Map<String, dynamic>? source) {
    return source?['name'];
  }
}
