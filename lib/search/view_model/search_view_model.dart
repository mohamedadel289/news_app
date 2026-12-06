import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/search/data/data_sources/repository/search_repository.dart';
import 'package:news/search/view_model/search_states.dart';

class SearchViewModel extends Cubit<SearchStates> {
  final SearchRepository repository;
  SearchViewModel(this.repository) : super(SearchInitial());

  Future<void> searchNews(String query) async {
    if (query.trim().isEmpty) return;
    emit(SearchLoading());
    try {
      final newsList = await repository.searchNews(query);
      if (!isClosed) emit(SearchSuccess(newsList));
    } catch (error) {
      if (!isClosed) emit(SearchError(error.toString()));
    }
  }
}
