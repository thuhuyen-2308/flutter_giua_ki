/*import 'dart:convert';
import 'package:btth_giuaki/arcitle_model.dart';
import 'package:http/http.dart' as http;


// Thay thế YOUR_API_KEY bằng key của bạn
const String API_KEY = "2dd2b04965514bc491b5b47a682450c5"; 
const String API_URL = "https://newsapi.org/v2/top-headlines?country=us&apiKey=$API_KEY";

class NewsService {
  Future<List<Article>> fetchTopHeadlines() async {
    final response = await http.get(Uri.parse(API_URL));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articlesJson = data['articles'];
      
      // Chuyển List JSON thành List<Article>
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      // Xử lý lỗi (ví dụ: API key không hợp lệ)
      throw Exception('Failed to load news: ${response.statusCode}');
    }
  }
}*/

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'article_model.dart';

// Thay thế YOUR_API_KEY bằng key của bạn
const String API_KEY = "2dd2b04965514bc491b5b47a682450c5"; 
const String API_URL = "https://newsapi.org/v2/top-headlines?country=us&apiKey=$API_KEY";

class NewsService {
  Future<List<Article>> fetchTopHeadlines() async {
    final response = await http.get(Uri.parse(API_URL));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List articlesJson = data['articles'];
      
      // Chuyển List JSON thành List<Article>
      return articlesJson.map((json) => Article.fromJson(json)).toList();
    } else {
      // Xử lý lỗi (ví dụ: API key không hợp lệ)
      throw Exception('Failed to load news: ${response.statusCode}');
    }
  }
}
