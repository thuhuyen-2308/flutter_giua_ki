/*import 'package:btth_giuaki/arcitle_model.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; // Thư viện mở link


class Manhinhchitiet extends StatelessWidget {
  const Manhinhchitiet({super.key});

  // Hàm mở URL gốc
  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    // Sử dụng launchUrl để mở trình duyệt ngoài
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      // Nếu không mở được, thông báo lỗi (có thể dùng ScaffoldMessenger để hiển thị SnackBar)
      // throw 'Không thể mở $url'; 
      debugPrint('Không thể mở $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. NHẬN DỮ LIỆU TỪ ROUTING
    // Lấy đối tượng Article đã được truyền từ màn hình trước (Đúng!)
    // Sử dụng dấu chấm than (!) để khẳng định arguments không null
    final article = ModalRoute.of(context)!.settings.arguments as Article; 
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          article.title, 
          overflow: TextOverflow.ellipsis, // Giúp tiêu đề dài không tràn màn hình
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Hiển thị Hình ảnh lớn (nếu có)
            if (article.urlToImage != null)
              // Sử dụng Image.network để tải ảnh
              Image.network(
                article.urlToImage!,
                fit: BoxFit.cover,
                height: 250,
                width: double.infinity,
              ),
            const SizedBox(height: 16),
            
            // Hiển thị Tiêu đề
            Text(
              article.title,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),

            // Hiển thị Nội dung chi tiết
            Text(
              // Hiển thị content, nếu null thì hiển thị description
              article.content ?? article.description,
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),

            // 2. CHỨC NĂNG MỞ LINK GỐC (Đúng!)
            ElevatedButton.icon(
              icon: const Icon(Icons.public),
              label: const Text('Đọc bài viết gốc trong trình duyệt'),
              onPressed: () => _launchURL(article.url),
            ),
          ],
        ),
      ),
    );
  }
}*/




// screenchitietb6.dart
// screenchitietb6.dart
// screenchitietb6.dart// news_detail_screen.dart

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart'; 
import 'article_model.dart'; // Đã chuẩn hóa

class ChiTiet extends StatelessWidget { // Đã chuẩn hóa tên class
  static const String routeName = '/news_detail'; // Đã chuẩn hóa tên route (Ví dụ: /news_detail)

  const ChiTiet({super.key});

  // Hàm mở URL gốc
  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      debugPrint('Không thể mở $url');
      // Thường sẽ hiển thị SnackBar báo lỗi tại đây
    }
  }

  @override
  Widget build(BuildContext context) {
    // 1. NHẬN DỮ LIỆU TỪ ROUTING
    // Lấy đối tượng Article đã được truyền từ màn hình trước
    final article = ModalRoute.of(context)!.settings.arguments as Article; 
    
    return Scaffold(
      appBar: AppBar(
        title: Text(
          article.title, 
          overflow: TextOverflow.ellipsis,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- 2. HÌNH ẢNH --
            if (article.urlToImage != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8.0),
                child: Image.network(
                  article.urlToImage!,
                  errorBuilder: (context, error, stackTrace) => 
                      const Icon(Icons.broken_image, size: 200, color: Colors.grey), 
                  fit: BoxFit.cover,
                  width: double.infinity,
                  height: 200,
                ),
              ),

            const SizedBox(height: 15),

            // --- 3. MÔ TẢ (Description) ---
            Text(
              article.description,
              style: const TextStyle(fontSize: 17, fontStyle: FontStyle.italic),
            ),
            const SizedBox(height: 20),

            // --- 4. NỘI DUNG ĐẦY ĐỦ (Content) ---
            Text(
              article.content ?? 'Đang cập nhật nội dung...',
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 30),

            // --- 5. NÚT ĐỌC BÀI VIẾT GỐC ---
            Center(
              child: ElevatedButton.icon(
                icon: const Icon(Icons.public),
                label: const Text('Đọc bài viết gốc trong trình duyệt'),
                // Chỉ cho phép click nếu URL hợp lệ
                onPressed: article.url.isNotEmpty ? () => _launchURL(article.url) : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}