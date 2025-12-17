// article_model.dart

class Article {
  final String title;
  final String description;
  final String? urlToImage;
  final String url;
  final String? content;
  final DateTime? publishedAt;

  Article({
    required this.title,
    required this.description,
    this.urlToImage,
    required this.url,
    this.content,
    this.publishedAt,
  });

  factory Article.fromJson(Map<String, dynamic> json) {
    // Hàm tiện ích: kiểm tra null, rỗng và trả về mặc định
    String _checkString(dynamic value, String defaultValue) {
      if (value == null || value.toString().trim().isEmpty) {
        return defaultValue;
      }
      return value.toString();
    }

    // Xử lý PublishedAt
    DateTime? date;
    if (json['publishedAt'] != null) {
        try {
            date = DateTime.parse(json['publishedAt']);
        } catch (_) {
            date = null;
        }
    }

    return Article(
      title: _checkString(json['title'], 'Tiêu đề không khả dụng'), 
      description: _checkString(json['description'], 'Không có mô tả'),
      urlToImage: json['urlToImage'] as String?, // Giữ nguyên có thể null
      url: _checkString(json['url'], ''), // URL phải có
      content: json['content'] as String?, // Giữ nguyên có thể null
      publishedAt: date,
    );
  }
}