import 'package:news/news/data/data_sources/news_data_sources.dart';
import 'package:news/news/data/models/News.dart';

class NewsFirebaseDataSources implements NewsDataSources {
  @override
  Future<List<News>> getNews(String sourceId) async {
    return [];
  }
}
