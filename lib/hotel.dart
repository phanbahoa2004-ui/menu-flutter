import 'package:flutter/material.dart';

class MyHotel extends StatelessWidget {
  const MyHotel({super.key});

  @override
  Widget build(BuildContext context) {
    // Đặt màu nền của Scaffold (nếu cần)
    return Scaffold(
      backgroundColor: Colors.white, // Màu nền trắng
      body: SafeArea(
        child: Column(
          children: [
            // Thanh trắng có viền cam (Phần trên)
            Container(
              margin: const EdgeInsets.all(10),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: Colors.orange, width: 2),
                borderRadius: BorderRadius.circular(8),
                //Thêm bóng đổ nếu muốn, nhưng hình ảnh không có
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 1,
                    blurRadius: 3,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.arrow_back, color: Colors.black),
                  const SizedBox(width: 8),
                  // Sử dụng Expanded để căn giữa và đẩy nội dung
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        // Dòng 1: Xung quanh vị trí hiện tại
                        Text(
                          'Xung quanh vị trí hiện tại',
                          style: TextStyle(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w500),
                        ),
                        SizedBox(height: 2),
                        // Dòng 2: Ngày tháng
                        Text(
                          '23 thg 10 – 24 thg 10',
                          style: TextStyle(
                              color: Colors.black54,
                              fontSize: 14,
                              fontWeight: FontWeight.w400),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // --- Đường phân cách ---

            // Thanh tùy chọn Sắp xếp, Lọc, Bản đồ (Phần dưới)
            Container(
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey, width: 0.5), // Đường kẻ mờ
                ),
                color: Colors.white,
              ),
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: const [
                  // Tùy chọn 1: Sắp xếp
                  FilterOption(
                    icon: Icons.swap_vert, // Icon sắp xếp (mũi tên lên-xuống)
                    text: 'Sắp xếp',
                    // Đặt màu cho icon Sắp xếp (có dấu chấm đỏ)
                    iconColor: Colors.red, // Dùng màu đỏ cho icon Sắp xếp
                  ),
                  
                  // Tùy chọn 2: Lọc
                  FilterOption(
                    icon: Icons.filter_list, // Icon Lọc
                    text: 'Lọc',
                    iconColor: Colors.black54,
                  ),

                  // Tùy chọn 3: Bản đồ
                  FilterOption(
                    icon: Icons.map_outlined, // Icon Bản đồ
                    text: 'Bản đồ',
                    iconColor: Colors.black54,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Widget tùy chỉnh cho từng tùy chọn (Sắp xếp, Lọc, Bản đồ)
class FilterOption extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color iconColor;

  const FilterOption({
    required this.icon,
    required this.text,
    required this.iconColor,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // Sử dụng Stack để thêm dấu chấm đỏ (như trong hình ảnh, trên icon Sắp xếp)
        // Áp dụng Stack có thể phức tạp, thay vào đó tôi chỉ dùng màu đỏ cho icon Sắp xếp
        Icon(
          icon,
          color: iconColor,
          size: 24,
        ),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}