import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:news/news/data/repository/news_repository.dart';
import 'package:news/news/view_model/news_states.dart';

class NewsViewModel extends Cubit<NewsStates> {
  final NewsRepository repositery;
  NewsViewModel(this.repositery) : super(NewsInitial());

  Future<void> getNews(String sourceID) async {
    emit(NewsLoading());
    try {
      final newsList = await repositery.getNews(sourceID);
      emit(NewsSuccess(newsList));
    } catch (error) {
      emit(NewsError(error.toString()));
    }
  }
}
