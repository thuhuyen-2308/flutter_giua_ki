// File: lib/manhinhmenu.dart

import 'package:flutter/material.dart';

class MenuManHinh extends StatelessWidget {
  const MenuManHinh({super.key});

  // ✅ Dữ liệu danh sách các bài tập và route tương ứng
  final List<Map<String, String>> menuItemsData = const [
    {'title': 'Bài 1: Classroom', 'route': '/bai1'},
    {'title': 'Bài 2: Hotel List', 'route': '/bai2'},
    {'title': 'Bài 3: StatefulWidget', 'route': '/bai3'},
    {'title': 'Bài 4: Login, Register Form', 'route': '/bai4'}, 
    {'title': 'Bài 5: Product List', 'route': '/bai5'},
    {'title': 'Bài 6: Routing (News)', 'route': '/bai6'},
    // ✅ Route cho Bài 7
    {'title': 'Bài 7: Login và Profile (API)', 'route': '/login_b7'}, 
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // --- APPBAR ---
      appBar: AppBar(
        // Icon Menu (3 gạch) ở góc trái (tự động hiện)
        automaticallyImplyLeading: true, 
        // Tiêu đề nằm ở giữa
        centerTitle: true, 
        
        // Cấu trúc 2 dòng chữ cho Tiêu đề
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.center, 
          children: [
            Text(
              'Lập trình ứng dụng di động',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            // Xuống hàng
            Text(
              'Thầy: Nguyễn Dũng',
              style: TextStyle(
                fontSize: 14,
                color: Colors.white70,
              ),
            ),
          ],
        ),
        actions: null, // Loại bỏ actions bên phải
      ),
      
      // --- DRAWER: Menu Sổ Dọc ở góc TRÁI ---
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero, 
          children: <Widget>[
            // Header của Drawer
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.deepPurple,
              ),
              child: Text(
                'DANH SÁCH BÀI TẬP',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            
            // Danh sách các Bài tập
            ...menuItemsData.map((item) {
              return ListTile(
                leading: const Icon(Icons.class_, color: Colors.deepPurple),
                title: Text(item['title']!),
                onTap: () {
                  // Đóng Drawer
                  Navigator.pop(context); 
                  // Điều hướng
                  Navigator.pushNamed(context, item['route']!);
                },
              );
            }).toList(),

            // ĐÃ XOÁ PHẦN THÔNG TIN TẠI ĐÂY
          ],
        ),
      ),
      
      // --- BODY: Phần thân thông báo ---
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(20.0),
          child: Text(
            ' BÀI TẬP GIỮA KỲ ',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.deepPurple, fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }
}