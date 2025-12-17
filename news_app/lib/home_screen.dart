import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'article.dart';  // Import model từ file article.dart

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Article> _articles = [];
  bool _isLoading = true;
  String _errorMessage = '';

  @override
  void initState() {
    super.initState();
    _fetchNews();
  }

  Future<void> _fetchNews() async {
    const String apiKey = '1d7ca0b65de84d47bb564183be42148d';  // Thay bằng API Key hợp lệ từ newsapi.org
    const String url = 'https://newsapi.org/v2/everything?q=tesla&from=2025-11-07&sortBy=publishedAt&apiKey=$apiKey';  // Thay country=us thành vn để lấy tin Việt Nam nếu cần
    
    try {
      debugPrint('Bắt đầu fetch API: $url');
      final response = await http.get(Uri.parse(url));
      debugPrint('Response status: ${response.statusCode}');
      debugPrint('Response body: ${response.body.substring(0, 200)}...');
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        debugPrint('Total results: ${data['totalResults']}');
        setState(() {
          _articles = (data['articles'] as List)
              .map((item) => Article.fromJson(item))
              .toList();
          _isLoading = false;
          _errorMessage = '';
        });
        debugPrint('Số bài viết: ${_articles.length}');
      } else {
        throw Exception('Lỗi khi tải dữ liệu: ${response.statusCode} - ${response.reasonPhrase}');
      }
    } catch (e) {
      debugPrint('Lỗi fetch: $e');
      setState(() {
        _isLoading = false;
        _errorMessage = e.toString();
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Lỗi: $_errorMessage'), duration: Duration(seconds: 10)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Danh sách Tin Tức')),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _errorMessage.isNotEmpty
              ? Center(child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(_errorMessage, style: TextStyle(color: Colors.red)),
                    SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _fetchNews,
                      child: Text('Thử lại'),
                    ),
                  ],
                ))
              : RefreshIndicator(
                  onRefresh: _fetchNews,
                  child: ListView.builder(
                    itemCount: _articles.length,
                    itemBuilder: (context, index) {
                      final article = _articles[index];
                      return ListTile(
                        leading: article.urlToImage.isNotEmpty
                            ? Image.network(article.urlToImage, width: 100, fit: BoxFit.cover, errorBuilder: (context, error, stack) => Icon(Icons.image_not_supported, size: 100))
                            : Icon(Icons.image_not_supported, size: 100),
                        title: Text(article.title),
                        subtitle: Text(article.description),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            '/detail',
                            arguments: article,
                          );
                        },
                      );
                    },
                  ),
                ),
    );
  }
}