import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/models/source.dart';

class SourceFirebaseDataSource implements SourcesDataSource {
  @override
  Future<List<Source>> getSources(String categoryId) async {
    // firebase logic to fetch sources based on categoryId
    return []; // return a list of sources fetched from Firebase
  }
}
