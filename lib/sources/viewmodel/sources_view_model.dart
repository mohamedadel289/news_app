import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/models/source.dart';

class SourcesViewModel with ChangeNotifier {
  final sourcesDataSource = SourcesDataSource();
  List<Source> sources = [];
  bool isLoading = false;
  String? errrorMessage;
  Future<void> getSources(String categoryId) async {
    isLoading = true;
    try {
      final Response = await sourcesDataSource.getSources(categoryId);
      if (Response.status == "ok" && Response.sources != null) {
        {
          sources = Response.sources!;
        }
      } else {
        errrorMessage = 'failed to load sources';
      }
    } catch (error) {
      errrorMessage = error.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
