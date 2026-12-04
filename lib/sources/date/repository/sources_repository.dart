import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/models/source.dart';

class SourcesRepository {
  final SourcesDataSource sourcesDataSource;
  const SourcesRepository(this.sourcesDataSource);

  Future<List<Source>> getSources(String categoryId) {
    return sourcesDataSource.getSources(categoryId);
  }
}
