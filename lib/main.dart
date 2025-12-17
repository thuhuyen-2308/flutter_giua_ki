
import 'package:btth_giuaki/bai7/loginb7.dart';
import 'package:btth_giuaki/bai7/profile.dart';
import 'package:btth_giuaki/classroom.dart';
import 'package:btth_giuaki/dkyb4.dart';
import 'package:btth_giuaki/hotel.dart';
import 'package:btth_giuaki/loginb4.dart';
import 'package:btth_giuaki/manhinhmenu.dart';
import 'package:btth_giuaki/menuscreenb6.dart';
import 'package:btth_giuaki/product.dart';
import 'package:btth_giuaki/screenchitietb6.dart';
import 'package:btth_giuaki/statewidget.dart';
import 'package:flutter/material.dart';

 // Import màn hình chi tiết

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ứng dụng Menu Flutter',
      theme: ThemeData(
        // Phối màu cơ bản
        primarySwatch: Colors.deepPurple,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Colors.white, // Màu chữ trên AppBar
        ),
        // Cài đặt font và text theme
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),
          bodyMedium: TextStyle(fontSize: 16),
        ),
      ),
      
      // Định nghĩa các route (tuyến đường) của ứng dụng
      initialRoute: '/',
      routes: {
        '/bai1': (context) => const ClassroomScreen(), 
        '/bai2': (context) => const HotelListScreen(),
        '/bai3': (context) => const StatefulWidgetScreen(),
        '/bai4': (context) => const RegisterScreen(), 
        '/bai5': (context) => const ProductList(),
        // Route chi tiết cho Đăng ký và Đăng nhập
        '/register_form': (context) => const RegisterScreen(),
        '/login_form': (context) => const LoginScreen(),
        // Route '/' là màn hình chính (MenuScreen)
        '/bai6': (context) => const Menu(), // Màn hình Danh sách khi bấm từ Menu
        '/news_detail': (context) => const ChiTiet(),
        // BÀI 7: Đăng nhập
        '/login_b7': (context) => const LoginScreenB7(),
        

        '/': (context) => const MenuManHinh(),

        
      },
      
      // Thiết lập Route nếu người dùng truy cập một route không tồn tại (Optional)
      onUnknownRoute: (settings) {
        return MaterialPageRoute(builder: (context) => const MenuManHinh());
      },
    );
  }
}








