import 'source.dart';

class SourceRespone {
  String? status;
  List<Source>? sources;

  SourceRespone({this.status, this.sources});

  factory SourceRespone.fromJson(Map<String, dynamic> json) => SourceRespone(
    status: json['status'] as String?,
    sources: (json['sources'] as List<dynamic>?)
        ?.map((e) => Source.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  // Map<String, dynamic> toJson() => {
  //   'status': status,
  //   'sources': sources?.map((e) => e.toJson()).toList(),
  // };
}
