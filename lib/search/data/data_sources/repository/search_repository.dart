// search_repository.dart
import 'package:news/news/data/models/News.dart';
import 'package:news/search/data/data_sources/search_data_source.dart';

class SearchRepository {
  final SearchDataSource dataSource;
  const SearchRepository(this.dataSource);

  Future<List<News>> searchNews(String query) {
    return dataSource.searchNews(query);
  }
}
