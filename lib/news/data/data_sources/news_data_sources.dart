import 'package:news/news/data/models/News.dart';

abstract class NewsDataSources {
  Future<List<News>> getNews(String sourceId);
}
