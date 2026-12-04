import 'package:material_ui/material_ui.dart';
import 'package:news/news/data/models/News.dart';
import 'package:news/news/data/repository/news_repository.dart';

class NewsViewModel with ChangeNotifier {
  final NewsRepository repositery;
  NewsViewModel(this.repositery);
  List<News> newsList = [];
  bool isLoading = false;
  String? errorMessage;
  Future<void> getNews(String sourceID) async {
    isLoading = true;
    try {
      newsList = await repositery.getNews(sourceID);
    } catch (error) {
      errorMessage = error.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
