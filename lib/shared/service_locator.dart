import 'package:news/news/data/data_sources/news_api_data_sources.dart';
import 'package:news/news/data/data_sources/news_data_sources.dart';
import 'package:news/news/data/repository/news_repository.dart';
import 'package:news/news/view_model/news_view_model.dart';
import 'package:news/sources/date/data_sources/sources_api_data_source.dart';
import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/repository/sources_repository.dart';
import 'package:news/sources/viewmodel/sources_view_model.dart';

class ServiceLocator {
  //Sources
  static SourcesDataSource sourcesDataSource = SourcesAPIDataSource();
  static SourcesRepository sourcesRepository = SourcesRepository(
    sourcesDataSource,
  );
  static SourcesViewModel sourcesViewModel = SourcesViewModel(
    sourcesRepository,
  );
  //News
  static NewsDataSources newsDataSources = NewsAPIDataSources();
  static NewsRepository newsRepository = NewsRepository(newsDataSources);
  static NewsViewModel newsViewModel = NewsViewModel(newsRepository);
}
