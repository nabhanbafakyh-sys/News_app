import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_api_model.dart';

class NewsService {
  static const String _apiKey = '344f0102e47346e7b26c16490ff50439';

  static Future<List<NewsArticle>> fetchTopHeadlines() async {
    final url =
        'https://newsapi.org/v2/everything?q=india&sortBy=publishedAt&apiKey=$_apiKey';

    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articles = data['articles'];

      return articles.map((json) => NewsArticle.fromJson(json)).toList();
    } else {
      throw Exception('Error fetching news');
    }
  }
}
