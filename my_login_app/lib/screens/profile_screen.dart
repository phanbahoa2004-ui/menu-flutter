import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  final Map<String, dynamic> userData;  // Dữ liệu user từ API

  const ProfileScreen({super.key, required this.userData});

  @override
  Widget build(BuildContext context) {
    // Parse dữ liệu từ API để dễ dùng
    final fullName = '${userData['firstName'] ?? ''} ${userData['lastName'] ?? ''}';  // Tên đầy đủ
    final company = userData['company']?['name'] ?? 'Dooley, Kozey and Cronin';  // Công ty (nếu có)
    final position = 'Product Management';  // Hardcode nếu không có trong API, hoặc lấy từ userData nếu có

    return Scaffold(
      appBar: AppBar(title: const Text('Hồ sơ nhân viên')),  // AppBar với tiêu đề
      body: SingleChildScrollView(  // Cho phép scroll nếu nội dung dài
        child: Column(
          children: [
            // Header với background blue, avatar và tên
            Container(
              color: Colors.blue,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundImage: NetworkImage(userData['image'] ?? 'https://dummyjson.com/icon/emilys/128'),  // Avatar từ API
                  ),
                  Text(fullName, style: const TextStyle(fontSize: 24, color: Colors.white)),  // Tên
                  Text(position, style: const TextStyle(color: Colors.white)),  // Chức vụ
                ],
              ),
            ),
            // Section Thông tin cá nhân
            const ListTile(title: Text('THÔNG TIN CÁ NHÂN', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.person),
              title: Text('Giới tính: ${userData['gender'] ?? 'Female'}'),
            ),
            ListTile(
              leading: const Icon(Icons.cake),
              title: Text('Tuổi: ${userData['age'] ?? '28'}'),
            ),
            // Section Liên hệ
            const ListTile(title: Text('LIÊN HỆ', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.phone),
              title: Text('Điện thoại: ${userData['phone'] ?? '+81 965-431-3024'}'),
            ),
            ListTile(
              leading: const Icon(Icons.email),
              title: Text('Email: ${userData['email'] ?? 'emily.johnson@x.dummyjson.com'}'),
            ),
            // Section Công việc & Học vấn
            const ListTile(title: Text('CÔNG VIỆC & HỌC VẤN', style: TextStyle(fontWeight: FontWeight.bold))),
            ListTile(
              leading: const Icon(Icons.work),
              title: Text('Công ty: $company'),
            ),
            ListTile(
              leading: const Icon(Icons.school),
              title: Text('Trường học: ${userData['university'] ?? 'University of Wisconsin-Madison'}'),
            ),
            // Button đăng xuất
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),  // Quay về login
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red, minimumSize: const Size(double.infinity, 50)),
                child: const Text('Đăng xuất'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}