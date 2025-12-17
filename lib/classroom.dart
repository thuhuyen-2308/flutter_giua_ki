import 'package:flutter/material.dart';

// --- Mô hình Dữ liệu cho một Lớp học ---
class Classroom {
  final String title;
  final String code;
  final int students;
  final Color color;
  final String imagePath; // Đường dẫn ảnh nền

  const Classroom({
    required this.title,
    required this.code,
    required this.students,
    required this.color,
    required this.imagePath,
  });
}

// --- Màn hình Chi tiết Bài 1 ---
class ClassroomScreen extends StatelessWidget {
  const ClassroomScreen({super.key});

  // Dữ liệu giả lập cho các lớp học (5 lớp)
  final List<Classroom> classes = const [
    Classroom(
      title: 'XML và ứng dụng - Nhóm 1',
      code: '2025-2026.1.TIN4583.001',
      students: 58,
      color: Color(0xFF5E35B1), // Tím đậm
      imagePath: 'assets/classroom_bg_1.jpg', // Cần có ảnh trong assets
    ),
    Classroom(
      title: 'Lập trình ứng dụng cho các thiết bị di động',
      code: '2025-2026.1.TIN4403.006',
      students: 55,
      color: Color(0xFFD32F2F), // Đỏ
      imagePath: 'assets/classroom_bg_2.jpg',
    ),
    Classroom(
      title: 'Lập trình ứng dụng cho các thiết bị di động',
      code: '2025-2026.1.TIN4403.005',
      students: 52,
      color: Color(0xFF1E88E5), // Xanh dương
      imagePath: 'assets/classroom_bg_3.jpg',
    ),
    Classroom(
      title: 'Lập trình ứng dụng cho các thiết bị di động',
      code: '2025-2026.1.TIN4403.004',
      students: 50,
      color: Color(0xFF7CB342), // Xanh lá
      imagePath: 'assets/classroom_bg_4.jpg',
    ),
    Classroom(
      title: 'Lập trình ứng dụng cho các thiết bị di động',
      code: '2025-2026.1.TIN4403.003',
      students: 52,
      color: Color(0xFFFDD835), // Vàng/Cam
      imagePath: 'assets/classroom_bg_5.jpg',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 1: Giao diện Classroom'),
      ),
      body: Container(
        color: Colors.grey[100], 
        child: ListView.builder(
          itemCount: classes.length,
          padding: const EdgeInsets.symmetric(vertical: 10.0),
          itemBuilder: (context, index) {
            final classItem = classes[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: ClassroomCard(classItem: classItem),
            );
          },
        ),
      ),
    );
  }
}

// --- Widget Card Tùy chỉnh cho Lớp học ---
class ClassroomCard extends StatelessWidget {
  final Classroom classItem;
  const ClassroomCard({super.key, required this.classItem});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Container(
        height: 150,
        decoration: BoxDecoration(
          color: classItem.color,
          // Sử dụng ảnh nền (cần đảm bảo file ảnh tồn tại)
          image: DecorationImage(
            image: const AssetImage('assets/classroom_bg_default.jpg'), // Dùng ảnh mặc định nếu không có
            fit: BoxFit.cover,
            alignment: Alignment.topRight,
            // Thêm lớp phủ màu để tăng độ tương phản
            colorFilter: ColorFilter.mode(classItem.color.withOpacity(0.5), BlendMode.srcOver), 
          ),
        ),
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    classItem.title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 5),
                  Text(
                    classItem.code,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white70,
                    ),
                  ),
                  const Spacer(),
                  // Hiển thị số học viên (theo ảnh mẫu)
                  Text(
                    '${classItem.students} học viên',
                    style: const TextStyle(fontSize: 14, color: Colors.white),
                  ),
                ],
              ),
            ),
            // Nút ba chấm ở góc trên bên phải
            Positioned(
              top: 8,
              right: 8,
              child: IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.white),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Tùy chọn cho ${classItem.title}')),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}