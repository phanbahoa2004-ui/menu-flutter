import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'profile_screen.dart';  // Import màn hình profile
// Nếu dùng loading spinner, import: import 'package:flutter_spinkit/flutter_spinkit.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller cho input fields
  final _usernameController = TextEditingController(text: 'emilys');  // Giá trị mẫu từ DummyJSON
  final _passwordController = TextEditingController(text: 'emilypass');  // Giá trị mẫu
  String _errorMessage = '';  // Biến lưu lỗi
  bool _isLoading = false;  // Biến kiểm soát loading

  // Hàm gọi API login
  Future<void> _login() async {
    setState(() {
      _isLoading = true;  // Bắt đầu loading
      _errorMessage = '';  // Reset lỗi
    });

    final url = Uri.parse('https://dummyjson.com/auth/login');  // Endpoint API DummyJSON
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},  // Header bắt buộc cho JSON
        body: jsonEncode({
          'username': _usernameController.text,  // Lấy giá trị từ input
          'password': _passwordController.text,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);  // Parse JSON response
        // Chuyển sang màn hình profile với dữ liệu user
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ProfileScreen(userData: data),
          ),
        );
      } else {
        setState(() {
          _errorMessage = 'Đăng nhập thất bại: ${response.reasonPhrase}';  // Hiển thị lỗi từ API
        });
      }
    } catch (e) {
      setState(() {
        _errorMessage = 'Lỗi kết nối: $e';  // Xử lý lỗi mạng hoặc khác
      });
    } finally {
      setState(() {
        _isLoading = false;  // Kết thúc loading
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),  // Padding xung quanh
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,  // Căn giữa dọc
            children: [
              const Icon(Icons.lock, size: 100, color: Colors.blue),  // Icon lock như hình ảnh
              const SizedBox(height: 20),  // Khoảng cách
              TextField(
                controller: _usernameController,
                decoration: const InputDecoration(
                  labelText: 'Username',  // Label
                  border: OutlineInputBorder(),  // Border input
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: _passwordController,
                obscureText: true,  // Ẩn password
                decoration: const InputDecoration(
                  labelText: 'Password',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 20),
              if (_isLoading) 
                // Loading spinner (nếu dùng flutter_spinkit: const SpinKitCircle(color: Colors.blue);)
                const CircularProgressIndicator(),  // Loading mặc định
              if (!_isLoading)
                ElevatedButton(
                  onPressed: _login,  // Gọi hàm login khi nhấn
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),  // Button full width
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),  // Bo tròn
                  ),
                  child: const Text('ĐĂNG NHẬP'),  // Text button
                ),
              if (_errorMessage.isNotEmpty)
                Text(_errorMessage, style: const TextStyle(color: Colors.red)),  // Hiển thị lỗi
            ],
          ),
        ),
      ),
    );
  }
}