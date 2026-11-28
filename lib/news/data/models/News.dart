import 'package:news/sources/date/models/source.dart';

class News {
  Source? source;
  String? author;
  String? title;
  dynamic description;
  String? url;
  dynamic urlToImage;
  DateTime? publishedAt;
  dynamic content;

  News({
    this.source,
    this.author,
    this.title,
    this.description,
    this.url,
    this.urlToImage,
    this.publishedAt,
    this.content,
  });

  factory News.fromJson(Map<String, dynamic> json) => News(
    source: json['source'] == null
        ? null
        : Source.fromJson(json['source'] as Map<String, dynamic>),
    author: json['author'] as String?,
    title: json['title'] as String?,
    description: json['description'] as dynamic,
    url: json['url'] as String?,
    urlToImage: json['urlToImage'] as dynamic,
    publishedAt: json['publishedAt'] != null
        ? DateTime.parse(json['publishedAt'] as String)
        : null,
    content: json['content'] as dynamic,
  );

  // Map<String, dynamic> toJson() => {
  //   'source': source?.toJson(),
  //   'author': author,
  //   'title': title,
  //   'description': description,
  //   'url': url,
  //   'urlToImage': urlToImage,
  //   'publishedAt': publishedAt?.toIso8601String(),
  //   'content': content,
  // };
}
