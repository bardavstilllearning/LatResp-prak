import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/article.dart';
import '../models/blog.dart';
import '../models/report.dart';

class SpaceApi {
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  Future<List<Article>> fetchArticles() async {
    final response = await http.get(Uri.parse('$baseUrl/articles/'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => Article.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat articles!');
    }
  }

  Future<Article> fetchArticleDetail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/articles/$id/'));
    if (response.statusCode == 200) {
      return Article.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail article!');
    }
  }

  Future<List<Blog>> fetchBlogs() async {
    final response = await http.get(Uri.parse('$baseUrl/blogs/'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => Blog.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat blogs!');
    }
  }

  Future<Blog> fetchBlogDetail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/blogs/$id/'));
    if (response.statusCode == 200) {
      return Blog.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail blog!');
    }
  }

  Future<List<Report>> fetchReports() async {
    final response = await http.get(Uri.parse('$baseUrl/reports/'));
    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => Report.fromJson(json)).toList();
    } else {
      throw Exception('Gagal memuat reports!');
    }
  }

  Future<Report> fetchReportDetail(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/reports/$id/'));
    if (response.statusCode == 200) {
      return Report.fromJson(json.decode(response.body));
    } else {
      throw Exception('Gagal memuat detail report!');
    }
  }
}
