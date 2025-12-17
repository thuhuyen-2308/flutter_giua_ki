// news_list_screen.dart

import 'package:btth_giuaki/screenchitietb6.dart';
import 'package:flutter/material.dart';
import 'article_model.dart'; // Đã chuẩn hóa
import 'news_service.dart'; // Đã chuẩn hóa

class Menu extends StatefulWidget { // Đã chuẩn hóa tên class
  static const String routeName = '/bai6'; // Định nghĩa route

  const Menu({super.key});

  @override
  State<Menu> createState() => _NewsListScreenState();
}

class _NewsListScreenState extends State<Menu> {
  late Future<List<Article>> _articles;

  @override
  void initState() {
    super.initState();
    // Bắt đầu tải dữ liệu khi khởi tạo State
    _articles = NewsService().fetchTopHeadlines();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tin Tức Nóng (Bài 6)')),
      body: FutureBuilder<List<Article>>(
        future: _articles,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } 
          if (snapshot.hasError) {
            return Center(child: Text('Lỗi: ${snapshot.error}'));
          } 
          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            // Hiển thị danh sách bài viết
            return ListView.builder(
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final article = snapshot.data![index];
                return ListTile(
                  leading: article.urlToImage != null
                      ? Image.network(
                          article.urlToImage!, 
                          width: 60, height: 60, 
                          fit: BoxFit.cover,
                          // Xử lý lỗi tải ảnh
                          errorBuilder: (_, __, ___) => 
                            const Icon(Icons.broken_image, size: 60, color: Colors.grey), 
                        )
                      : const Icon(Icons.image_not_supported, size: 60),
                  title: Text(article.title),
                  subtitle: Text(article.description, maxLines: 2, overflow: TextOverflow.ellipsis),
                  onTap: () {
                    // THỰC HIỆN ROUTING VÀ TRUYỀN DỮ LIỆU
                    Navigator.pushNamed(
                      context, 
                      ChiTiet.routeName, // Sử dụng routeName đã định nghĩa
                      arguments: article, // Truyền đối tượng Article
                    );
                  },
                );
              },
            );
          }
          return const Center(child: Text('Không có tin tức nào.'));
        },
      ),
    );
  }
}