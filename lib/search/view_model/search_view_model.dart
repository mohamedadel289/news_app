import 'package:flutter/foundation.dart';
import 'package:news/news/data/models/News.dart';
import 'package:news/search/data/data_sources/search_data_source.dart';

class SearchViewModel with ChangeNotifier {
  final _dataSource = SearchDataSource();

  List<News> newsList = [];
  bool isLoading = false;
  String? errorMessage;
  bool _disposed = false;

  Future<void> searchNews(String query) async {
    if (query.trim().isEmpty) return;

    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final response = await _dataSource.searchNews(query);
      newsList = response.NewsList ?? [];
    } catch (e) {
      errorMessage = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }

  @override
  void notifyListeners() {
    if (!_disposed) super.notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
