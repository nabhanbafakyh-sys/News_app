// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'news_article.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NewsArticle _$NewsArticleFromJson(Map<String, dynamic> json) => NewsArticle(
  title: json['title'] as String?,
  imageUrl: json['urlToImage'] as String?,
  sourceName: NewsArticle._sourceNameFromJson(
    json['sourceName'] as Map<String, dynamic>?,
  ),
);

Map<String, dynamic> _$NewsArticleToJson(NewsArticle instance) =>
    <String, dynamic>{
      'title': instance.title,
      'urlToImage': instance.imageUrl,
      'sourceName': instance.sourceName,
    };
