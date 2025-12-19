import 'package:flutter/material.dart';
import '../core/services/rss_news_service.dart';
import '../core/constants/rss_sources.dart';
import '../models/article_model.dart';

class NewsProvider extends ChangeNotifier {
  final RssNewsService _rss = RssNewsService();
  List<Article> articles = [];
  bool loading = false;

  String country = 'us';

  Future<void> loadNews() async {
    loading = true;
    notifyListeners();

    final url = RssSources.sources[country]?['general'] ?? '';
    articles = await _rss.fetchFromRss(url);

    loading = false;
    notifyListeners();
  }

  void updateCountry(String c) {
    country = c;
    loadNews();
  }
}
