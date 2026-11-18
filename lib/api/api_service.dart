import 'dart:convert';

import 'package:http/http.dart' as https;
import 'package:news/models/source_respone/source_respone.dart';

class ApiService {
  static Future<SourceRespone> getSources(String categoryId) async {
    final url = Uri.https('newsapi.org', '/v2/top-headlines/sources', {
      'apiKey': '0eb98303135f46d5826989525040dff5',
      'category': categoryId,
    });
    final response = await https.get(url);
    final Map<String, dynamic> jsonResponse = json.decode(response.body);
    return SourceRespone.fromJson(jsonResponse);
  }
}
