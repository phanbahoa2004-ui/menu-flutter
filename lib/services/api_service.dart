import 'package:dio/dio.dart';
import '../models/product.dart';
import 'dio_client.dart';

class ApiService {
  static final Dio _dio = DioClient.instance..options.baseUrl = 'https://dummyjson.com'; // Thay API mới

  static Future<List<Product>> getProducts() async {
    final response = await _dio.get('/products');
    return (response.data as List).map((e) => Product.fromJson(e)).toList();
  }

  static Future<List<String>> getCategories() async {
    final response = await _dio.get('/products/categories');
    return List<String>.from(response.data);
  }

  static Future<List<Product>> getProductsByCategory(String category) async {
    final response = await _dio.get('/products/category/$category');
    return (response.data as List).map((e) => Product.fromJson(e)).toList();
  }

  static Future<Product> getProductById(int id) async {
    final response = await _dio.get('/products/$id');
    return Product.fromJson(response.data);
  }
}