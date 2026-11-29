import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news/shared/constants/api_constants.dart';
import 'package:news/sources/date/models/source_respone.dart';

class SourcesDataSource {
  Future<SourceRespone> getSources(String categoryId) async {
    final url = Uri.https(ApiConstants.baseUrl, ApiConstants.sourcesEndpoint, {
      'apiKey': ApiConstants.apiKey,
      'category': categoryId,
    });
    final response = await http.get(url);
    final Map<String, dynamic> jsonResponse = json.decode(response.body);
    return SourceRespone.fromJson(jsonResponse);
  }
}
