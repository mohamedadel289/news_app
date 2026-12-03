import 'package:news/news/data/data_sources/news_api_data_sources.dart';
import 'package:news/news/data/data_sources/news_data_sources.dart';
import 'package:news/news/data/models/News.dart';

class NewsRepository {
  final NewsDataSources newsDataSource = NewsAPIDataSources();
  Future<List<News>> getNews(String sourceId) {
    return newsDataSource.getNews(sourceId);
  }
}
