import 'package:news/news/data/data_sources/news_api_data_sources.dart';
import 'package:news/news/data/data_sources/news_data_sources.dart';
import 'package:news/news/data/repository/news_repository.dart';
import 'package:news/news/view_model/news_view_model.dart';

class ServiceLocator {
  static NewsDataSources newsDataSources = NewsAPIDataSources();
  static NewsRepository newsRepository = NewsRepository(newsDataSources);
  static NewsViewModel newsViewModel = NewsViewModel(newsRepository);
}
