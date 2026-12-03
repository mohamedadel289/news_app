import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/shared/constants/api_constants.dart';
import 'package:news/sources/date/data_sources/sources_data_source.dart';
import 'package:news/sources/date/models/source.dart';
import 'package:news/sources/date/models/source_respone.dart';

class SourcesAPIDataSource implements SourcesDataSource {
  @override
  Future<List<Source>> getSources(String categoryId) async {
    final url = Uri.https(ApiConstants.baseUrl, ApiConstants.sourcesEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'category': categoryId,
    });
    final response = await http.get(url);
    final Map<String, dynamic> jsonResponse = json.decode(response.body);
    final Response = SourceRespone.fromJson(jsonResponse);
    if (Response.status == "ok" && Response.sources != null) {
      {
        return Response.sources!;
      }
    } else {
      throw Exception('failed to load sources');
    }
  }
}
