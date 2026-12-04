import 'package:flutter/foundation.dart';
import 'package:news/sources/date/models/source.dart';
import 'package:news/sources/date/repository/sources_repository.dart';

class SourcesViewModel with ChangeNotifier {
  final SourcesRepository repositery;
  SourcesViewModel(this.repositery);
  List<Source> sources = [];
  bool isLoading = false;
  String? errorMessage;
  Future<void> getSources(String categoryId) async {
    isLoading = true;
    try {
      sources = await repositery.getSources(categoryId);
    } catch (error) {
      errorMessage = error.toString();
    }
    isLoading = false;
    notifyListeners();
  }
}
