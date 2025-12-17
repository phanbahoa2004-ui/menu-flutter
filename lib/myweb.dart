import 'package:flutter/material.dart';

class MyWeb extends StatelessWidget {
  const MyWeb({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
    );
  }

  Widget myBody() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: const [
                  Icon(Icons.notifications, size: 28),
                  SizedBox(width: 12),
                  Icon(Icons.extension, size: 32),
                ],
              ),

          const SizedBox(height: 50),

          // Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Welcome,",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "Charlie",
                style: TextStyle(
                  fontSize:28 
                ),
              )
            ],
          ),

          const SizedBox(height: 24),

          // Saved Places Title
          const Text(
            "Saved Places",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          // Grid of images
          Expanded(
//        Expanded(...)
// Widget này mở rộng con của nó để chiếm toàn bộ không gian trống còn lại trong bố cục cha (thường nằm trong Column hoặc Row).
// Ở đây, GridView nằm trong Expanded, nghĩa là lưới ảnh sẽ giãn ra chiếm toàn bộ chiều cao còn lại của màn hình.
            child: GridView.count(
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
//                GridView.count(...)
// Đây là lưới hiển thị (grid layout) có số cột cố định.
// Cụ thể:
// crossAxisCount: 2 → mỗi hàng có 2 cột.
// crossAxisSpacing: 10 → khoảng cách ngang giữa các ô là 10 pixels.
// mainAxisSpacing: 10 → khoảng cách dọc giữa các hàng là 10 pixels
              children: [
                _placeCard('assets/img1.jpg'),
                _placeCard('assets/img1.jpg'),
                _placeCard('assets/img1.jpg'),
                _placeCard('assets/img1.jpg'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Widget tạo thẻ ảnh
   Widget _placeCard(String imagePath) {
// Widget _placeCard(String imagePath)
// Đây là một hàm trả về widget.
// Tham số imagePath là đường dẫn ảnh (ví dụ: 'assets/img1.jpg').
// _placeCard thường được gọi bên trong GridView hoặc ListView để hiển thị nhiều ảnh.
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
//         ClipRRect(...)
// Đây là widget cắt (clip) nội dung con theo một hình chữ nhật bo góc (Rounded Rectangle).
// Ở đây, borderRadius: BorderRadius.circular(12) → các góc được bo tròn 12 pixel.
      child: Image.asset(
        imagePath,
        fit: BoxFit.cover,
      ),
//           Image.asset(imagePath, fit: BoxFit.cover)
// Dùng để hiển thị ảnh từ thư mục assets (nội bộ ứng dụng Flutter).
// fit: BoxFit.cover giúp ảnh phóng to hoặc thu nhỏ sao cho phủ kín khung,
// có thể bị cắt bớt để giữ tỉ lệ gốc → tránh bị méo.
    );
  }
}
