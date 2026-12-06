import 'package:news/news/data/data_sources/news_api_data_sources.dart';
import 'package:news/news/data/data_sources/news_data_sources.dart';
import 'package:news/news/data/repository/news_repository.dart';
import 'package:news/news/view_model/news_view_model.dart';
import 'package:news/search/data/data_sources/repository/search_repository.dart';
import 'package:news/search/data/data_sources/search_data_source.dart';
import 'package:news/search/view_model/search_view_model.dart';
import 'package:news/sources/date/data_sources/sources_api_data_source.dart';
import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/repository/sources_repository.dart';
import 'package:news/sources/viewmodel/sources_view_model.dart';

class ServiceLocator {
  //Sources
  static final SourcesDataSource sourcesDataSource = SourcesAPIDataSource();
  static final SourcesRepository sourcesRepository = SourcesRepository(
    sourcesDataSource,
  );
  static SourcesViewModel get sourcesViewModel => SourcesViewModel(
    sourcesRepository,
  );
  //News
  static final NewsDataSources newsDataSources = NewsAPIDataSources();
  static final NewsRepository newsRepository = NewsRepository(newsDataSources);
  static NewsViewModel get newsViewModel => NewsViewModel(newsRepository);
  //search
  // Search
  static final SearchDataSource searchDataSource = SearchDataSource();
  static final SearchRepository searchRepository = SearchRepository(
    searchDataSource,
  );
  static SearchViewModel get searchViewModel => SearchViewModel(
    searchRepository,
  );
}
