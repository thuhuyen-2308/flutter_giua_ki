import 'package:flutter/material.dart';
import 'auth_data.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey();
  final TextEditingController _passwordController = TextEditingController();
  
  String _name = '';
  String _email = '';
  String _password = '';

  // Hàm xử lý Đăng ký
  void _submitRegister() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    _formKey.currentState!.save();
    
    // Lưu dữ liệu vào AuthData
    AuthData.userName = _name;
    AuthData.email = _email;
    AuthData.password = _password;
    
    // Chuyển sang màn hình Đăng nhập sau khi đăng ký
    Navigator.pushReplacementNamed(context, '/login_form');

    _showSuccessDialog('Đăng ký thành công! Đã chuyển sang màn hình Đăng nhập.');
  }

  void _showSuccessDialog(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
  
  // Widget cho TextFormField tùy chỉnh theo ảnh mẫu
  Widget _buildAuthField({
    required String label,
    required IconData icon,
    required String hint,
    required String? Function(String?) validator,
    required void Function(String?) onSaved,
    bool isPassword = false,
    TextEditingController? controller,
  }) {
    // Trạng thái hiển thị mật khẩu
    bool _isObscure = isPassword; 
    
    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              controller: controller,
              obscureText: _isObscure && isPassword,
              decoration: InputDecoration(
                labelText: label,
                prefixIcon: Icon(icon, color: Colors.black54),
                // Sử dụng OutlineInputBorder và fill color cho giao diện đẹp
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
                // Icon ẩn/hiện mật khẩu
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
            Padding(
              padding: const EdgeInsets.only(left: 15.0, top: 4, bottom: 15),
              child: Text(
                hint,
                style: const TextStyle(color: Colors.black54, fontSize: 13),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Phối màu Tím/Đỏ theo ảnh mẫu
    const Color primaryColor = Color(0xFFC70039); 
    const Color buttonColor = Color(0xFF6A1B9A);
    const Color backgroundColor = Color(0xFFF0F0F0); 

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        title: const Text('Form Đăng ký tài khoản'),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: <Widget>[
              // --- Tên Người Dùng ---
              _buildAuthField(
                label: 'Tên người dùng',
                icon: Icons.person,
                hint: 'Vui lòng nhập tên người dùng',
                validator: (value) {
                  if (value!.isEmpty || value.length < 3) return 'Tên không hợp lệ.';
                  return null;
                },
                onSaved: (value) => _name = value!,
              ),

              // --- Email ---
              _buildAuthField(
                label: 'Email',
                icon: Icons.email,
                hint: 'Vui lòng nhập email',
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
                hint: 'Vui lòng nhập mật khẩu',
                isPassword: true,
                controller: _passwordController,
                validator: (value) {
                  if (value!.isEmpty || value.length < 6) return 'Mật khẩu phải dài ít nhất 6 ký tự.';
                  return null;
                },
                onSaved: (value) => _password = value!,
              ),

              // --- Xác nhận Mật khẩu ---
              _buildAuthField(
                label: 'Xác nhận Mật khẩu',
                icon: Icons.refresh, // Giống icon trong ảnh
                hint: 'Vui lòng xác nhận mật khẩu',
                isPassword: true,
                validator: (value) {
                  if (value != _passwordController.text) return 'Mật khẩu xác nhận không khớp.';
                  return null;
                },
                onSaved: (value) {}, // Không cần lưu
              ),

              const SizedBox(height: 20),

              // --- NÚT ĐĂNG KÝ ---
              ElevatedButton(
                onPressed: _submitRegister,
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                // Sử dụng 'Đăng KÝ' để đúng logic
                child: const Text('ĐĂNG KÝ', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              ),

              const SizedBox(height: 20),

              // --- NÚT CHUYỂN ĐỔI SANG ĐĂNG NHẬP ---
              TextButton(
                onPressed: () {
                   Navigator.pushReplacementNamed(context, '/login_form');
                },
                child: const Text(
                  'Đã có tài khoản? Đăng nhập ngay',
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