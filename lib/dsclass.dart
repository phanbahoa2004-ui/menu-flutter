import 'package:flutter/material.dart';

// 1) Model dữ liệu
class Course {
  final String title;
  final String code;
  final String siso;
  final String background;

  Course({
    required this.title,
    required this.code,
    required this.siso,
    required this.background,
  });

  String get subtitle => code;
}
class Myclass extends StatelessWidget {
  Myclass({Key? key}) : super(key: key);

  // 2) Danh sách dữ liệu (ví dụ tạo 10 phần tử khác nhau)
 final List<Course> courses = [
  Course(
    title: "XML và ứng dụng - Nhóm 1",
    code: "2025-2026.1.TIN4583.001",
    siso: "58 học viên",
    background: "https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg",
  ),
  Course(
    title: "Lập trình ứng dụng cho các t...",
    code: "2025-2026.1.TIN4403.006",
    siso: "55 học viên",
    background: "https://png.pngtree.com/background/20210714/original/pngtree-blackboard-creative-hand-drawn-education-learning-background-picture-image_1219922.jpg",
  ),
  Course(
    title: "Lập trình ứng dụng cho các t...",
    code: "2025-2026.1.TIN4403.005",
    siso: "52 học viên",
    background: "https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg",
  ),
  Course(
    title: "Lập trình ứng dụng cho các t...",
    code: "2025-2026.1.TIN4403.004",
    siso: "50 học viên",
    background: "https://png.pngtree.com/background/20210714/original/pngtree-blackboard-creative-hand-drawn-education-learning-background-picture-image_1219922.jpg",
  ),
  Course(
    title: "Lập trình ứng dụng cho các t...",
    code: "2025-2026.1.TIN4403.003",
    siso: "52 học viên",
    background: "https://png.pngtree.com/background/20210712/original/pngtree-book-education-online-learning-blue-background-picture-image_1183715.jpg",
  ),
];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Danh sách khóa học')),
      body: SafeArea(child: myBody()),
    );
  }

  // 3) Sử dụng ListView.builder
  Widget myBody() {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: courses.length,
      itemBuilder: (context, index) {
        final course = courses[index];
        return item(course, context);
      },
    );
  }

  // 4) item nhận dữ liệu Course để hiển thị
 Widget item(Course course, BuildContext context) {
  return Container(
    margin: const EdgeInsets.only(left: 20, right: 20, bottom: 10),
    padding: const EdgeInsets.all(10),
    decoration: BoxDecoration(
      image: DecorationImage(
    image: NetworkImage(course.background), // ✅ load ảnh từ web
    fit: BoxFit.cover,
  ),
  borderRadius: BorderRadius.circular(12),
    ),
    height: 100,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Thông tin bên trái
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  course.title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, color: Colors.white),
                ),
                Text(course.subtitle, style: const TextStyle(color: Colors.white)),
              ],
            ),
            Text(course.siso, style: const TextStyle(color: Colors.white)),
          ],
        ),
        IconButton(
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Bấm vào ${course.title}')),
            );
          },
          icon: const Icon(Icons.more_horiz, color: Colors.white),
        ),
      ],
    ),
  );
}
}