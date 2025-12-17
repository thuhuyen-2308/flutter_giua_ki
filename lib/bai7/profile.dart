import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class ProfilePageB7 extends StatefulWidget {
  final String token;
  const ProfilePageB7({super.key, required this.token});

  @override
  State<ProfilePageB7> createState() => _ProfilePageB7State();
}

class _ProfilePageB7State extends State<ProfilePageB7> {
  Map<String, dynamic>? userData;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchData();
  }

  Future<void> _fetchData() async {
    try {
      final response = await Dio().get(
        'https://dummyjson.com/auth/me',
        options: Options(headers: {'Authorization': 'Bearer ${widget.token}'}),
      );
      if (mounted) setState(() { userData = response.data; isLoading = false; });
    } catch (e) {
      if (mounted) setState(() { isLoading = false; });
    }
  }

  // Hàm vẽ dòng thông tin cực kỳ an toàn (chống lỗi Null subtype String)
  Widget _buildRow(String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Text("$label: ", style: const TextStyle(fontWeight: FontWeight.bold)),
          Expanded(child: Text(value?.toString() ?? "Chưa có dữ liệu")),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Thông tin cá nhân")),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : userData == null
              ? const Center(child: Text("Không tải được dữ liệu"))
              : ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage(userData!['image'] ?? 'https://via.placeholder.com/150'),
                    ),
                    const SizedBox(height: 20),
                    Center(
                      child: Text(
                        "${userData!['firstName'] ?? ''} ${userData!['lastName'] ?? ''}",
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const Divider(height: 40),
                    _buildRow("Username", userData!['username']),
                    _buildRow("Email", userData!['email']),
                    _buildRow("Giới tính", userData!['gender']),
                    _buildRow("Tuổi", userData!['age']),
                    _buildRow("Nhóm máu", userData!['bloodGroup']),
                    _buildRow("Địa chỉ IP", userData!['ip']),
                    _buildRow("Địa chỉ MAC", userData!['macAddress']),
                  ],
                ),
    );
  }
}