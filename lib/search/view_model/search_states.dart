// search_states.dart
import 'package:news/news/data/models/News.dart';

abstract class SearchStates {}

class SearchInitial extends SearchStates {}

class SearchLoading extends SearchStates {}

class SearchSuccess extends SearchStates {
  final List<News> newsList;
  SearchSuccess(this.newsList);
}

class SearchError extends SearchStates {
  final String error;
  SearchError(this.error);
}
