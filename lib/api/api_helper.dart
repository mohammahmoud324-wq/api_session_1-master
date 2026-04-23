import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/models.dart';

class ApiHelper {
  Future<ArticlesList> getArticles() async {
    Uri url = Uri.https(
      'newsapi.org',
      '/v2/everything',
      {
        'q': 'apple',
        'from': '2026-04-22',
        'to': '2026-04-22',
        'sortBy': 'popularity',
        'apiKey': 'ea9469e4f15649d08515c529b1dcf18b',
      },
    );

    var response = await http.get(url);
    String responseBody = response.body;
    var json = jsonDecode(responseBody);
    return ArticlesList.fromJson(json);
  }
}