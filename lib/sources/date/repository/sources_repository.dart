import 'package:news/sources/date/data_sources/sources_api_data_source.dart';
import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/models/source.dart';

class SourcesRepository {
  final SourcesDataSource sourcesDataSource = SourcesAPIDataSource();

  Future<List<Source>> getSources(String categoryId) {
    return sourcesDataSource.getSources(categoryId);
  }
}
