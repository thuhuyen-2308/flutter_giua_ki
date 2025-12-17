import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'profile.dart'; // Đảm bảo file profile.dart nằm cùng thư mục

class LoginScreenB7 extends StatefulWidget {
  const LoginScreenB7({super.key});

  @override
  State<LoginScreenB7> createState() => _LoginScreenB7State();
}

class _LoginScreenB7State extends State<LoginScreenB7> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _passController = TextEditingController();
  bool _isLoading = false;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _isLoading = true);

    try {
      final response = await Dio().post(
        'https://dummyjson.com/auth/login',
        data: {
          "username": _userController.text.trim(),
          "password": _passController.text.trim(),
        },
      );

      // SỬA LỖI DÒNG 88: Lấy accessToken hoặc token (tùy phiên bản API)
      final String? token = response.data['accessToken'] ?? response.data['token'];

      if (token != null && mounted) {
        // Chuyển sang Profile ngay lập tức
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => ProfilePageB7(token: token)),
        );
      } else {
        throw Exception("Không lấy được mã Token từ Server");
      }
    } on DioException catch (e) {
      String msg = e.response?.data['message'] ?? "Sai tài khoản hoặc mật khẩu!";
      if (mounted) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Đăng nhập")),
      body: Padding(
        padding: const EdgeInsets.all(25),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text("HỆ THỐNG ĐĂNG NHẬP", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),
              TextFormField(controller: _userController, decoration: const InputDecoration(labelText: "Username", border: OutlineInputBorder())),
              const SizedBox(height: 15),
              TextFormField(controller: _passController, decoration: const InputDecoration(labelText: "Password", border: OutlineInputBorder()), obscureText: true),
              const SizedBox(height: 25),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  child: _isLoading ? const CircularProgressIndicator() : const Text("ĐĂNG NHẬP"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}