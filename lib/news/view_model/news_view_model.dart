import 'package:flutter/material.dart';
import 'package:news/news/data/data_sources/news_data_sources.dart';
import 'package:news/news/data/models/News.dart';

class NewsViewModel with ChangeNotifier {
  final newsDataSources = NewsDataSources();
  List<News> NewsList = [];
  bool isLoading = false;
  String? errorMessage;
  Future<void> getNews(String sourceID) async {
    isLoading = true;
    try {
      final newsResponse = await newsDataSources.getNews(sourceID);
      if (newsResponse.status == 'ok' && newsResponse.NewsList != null) {
        NewsList = newsResponse.NewsList!;
      } else {
        errorMessage = 'An error occurred';
      }
    } catch (error) {
      errorMessage = error.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
