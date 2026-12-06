import 'package:news/news/data/models/News.dart';

abstract class NewsStates {}

class NewsInitial extends NewsStates {}

class NewsLoading extends NewsStates {}

class NewsSuccess extends NewsStates {
  final List<News> newsList;
  NewsSuccess(this.newsList);
}

class NewsError extends NewsStates {
  final String error;
  NewsError(this.error);
}
