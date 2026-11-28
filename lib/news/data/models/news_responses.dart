import 'News.dart';

class NewsResponses {
  String? status;
  int? totalResults;
  List<News>? NewsList;

  NewsResponses({this.status, this.totalResults, this.NewsList});

  factory NewsResponses.fromJson(Map<String, dynamic> json) => NewsResponses(
    status: json['status'] as String?,
    totalResults: json['totalResults'] as int?,
    NewsList: (json['articles'] as List<dynamic>?)
        ?.map((e) => News.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  // Map<String, dynamic> toJson() => {
  //   'status': status,
  //   'totalResults': totalResults,
  //   'articles': NewsList?.map((e) => e.toJson()).toList(),
  // };
}
