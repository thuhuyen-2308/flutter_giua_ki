import 'package:flutter/material.dart';
import 'auth_data.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  String _email = '';
  String _password = '';

  void _submitLogin() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    
    // Kiểm tra đăng nhập với dữ liệu đã lưu
    if (_email == AuthData.email && _password == AuthData.password && AuthData.isRegistered) {
      _showSuccessDialog('Đăng nhập thành công! Chào mừng ${AuthData.userName}.');
    } else if (!AuthData.isRegistered) {
       _showErrorDialog('Bạn chưa đăng ký! Vui lòng Đăng ký trước.');
    } else {
      _showErrorDialog('Email hoặc Mật khẩu không đúng.');
    }
  }
  
  void _showSuccessDialog(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void _showErrorDialog(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), backgroundColor: Colors.red),
    );
  }

  // Widget cho TextFormField tùy chỉnh (tái sử dụng từ RegisterScreen)
  Widget _buildAuthField({
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    required void Function(String?) onSaved,
    bool isPassword = false,
  }) {
    // Trạng thái hiển thị mật khẩu
    bool _isObscure = isPassword; 
    
    return StatefulBuilder(
      builder: (context, setState) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 15.0),
          child: TextFormField(
            obscureText: _isObscure && isPassword,
            decoration: InputDecoration(
              labelText: label,
              prefixIcon: Icon(icon, color: Colors.black54),
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Colors.grey.shade300),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(color: Theme.of(context).primaryColor, width: 2),
              ),
              suffixIcon: isPassword
                  ? IconButton(
                      icon: Icon(_isObscure ? Icons.visibility_off : Icons.visibility, color: Colors.grey),
                      onPressed: () {
                        setState(() {
                          _isObscure = !_isObscure;
                        });
                      },
                    )
                  : null,
            ),
            validator: validator,
            onSaved: onSaved,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Phối màu Tím/Đỏ
    const Color primaryColor = Color(0xFFC70039); 
    const Color buttonColor = Color(0xFF6A1B9A);
    const Color backgroundColor = Color(0xFFF0F0F0); 

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Form Đăng nhập'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              // Tiêu đề Đăng nhập
              Text(
                'Chào mừng trở lại!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 30),

              // --- Email ---
              _buildAuthField(
                label: 'Email',
                icon: Icons.email,
                validator: (value) {
                  if (value!.isEmpty || !value.contains('@')) return 'Email không hợp lệ.';
                  return null;
                },
                onSaved: (value) => _email = value!,
              ),

              // --- Mật khẩu ---
              _buildAuthField(
                label: 'Mật khẩu',
                icon: Icons.lock,
                isPassword: true,
                validator: (value) {
                  if (value!.isEmpty || value.length < 6) return 'Mật khẩu phải dài ít nhất 6 ký tự.';
                  return null;
                },
                onSaved: (value) => _password = value!,
              ),

              const SizedBox(height: 30),

              // --- NÚT ĐĂNG NHẬP ---
              ElevatedButton(
                onPressed: _submitLogin,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('ĐĂNG NHẬP', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),

              const SizedBox(height: 20),

              // --- NÚT CHUYỂN ĐỔI SANG ĐĂNG KÝ ---
              TextButton(
                onPressed: () {
                   Navigator.pushReplacementNamed(context, '/register_form');
                },
                child: const Text(
                  'Chưa có tài khoản? Đăng ký ngay',
                  style: TextStyle(color: primaryColor, fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}