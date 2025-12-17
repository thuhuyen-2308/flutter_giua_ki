// File: services/auth_b7_service.dart

import 'package:btth_giuaki/bai7/user_model.dart';
import 'package:dio/dio.dart';


class AuthServiceB7 {
  final Dio _dio = Dio();
  final String baseUrl = "https://dummyjson.com/auth";

  // 1. Hàm Đăng nhập: Trả về Token
  Future<String> login(String username, String password) async {
    try {
      final response = await _dio.post(
        '$baseUrl/login',
        data: {
          "username": username,
          "password": password,
          "expiresInMins": 30,
        },
        options: Options(headers: {'Content-Type': 'application/json'}),
      );

      if (response.statusCode == 200) {
        // Trả về token
        return response.data['token'] as String;
      }
      // Đây là trường hợp hiếm, nhưng vẫn xử lý
      throw Exception("Đăng nhập thất bại. Mã trạng thái: ${response.statusCode}");
    } on DioException catch (e) {
      String errorMsg = e.response?.data?['message'] ?? e.message ?? 'Lỗi mạng hoặc không xác định.';
      throw Exception(errorMsg);
    }
  }
  
  // 2. Hàm Lấy thông tin Profile: Trả về đối tượng UserB7
  Future<User> getProfile(String token) async {
     try {
      final response = await _dio.get(
        '$baseUrl/me',
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        ),
      );

      if (response.statusCode == 200) {
        // Phân tích cú pháp Map<String, dynamic> thành UserB7
        return User.fromJson(response.data as Map<String, dynamic>);
      }
      throw Exception("Không thể tải hồ sơ. Mã trạng thái: ${response.statusCode}");
    } on DioException catch (e) {
      String errorMsg = e.response?.data?['message'] ?? e.message ?? 'Lỗi tải hồ sơ.';
      throw Exception(errorMsg);
    }
  }
}