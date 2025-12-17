import 'package:flutter/material.dart';

// --- Mô hình Dữ liệu cho Sản phẩm (Product Model) ---
class ProductModel {
  final String id;
  final String name;
  final double price;
  final String imagePath;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.imagePath,
  });
}

// --- Màn hình chính của Bài 5 ---
class ProductList extends StatelessWidget {
  const ProductList({super.key});

  // Dữ liệu giả lập cho các sản phẩm (Sử dụng 8 sản phẩm để lấp đầy lưới)
  final List<ProductModel> products = const [
    ProductModel(
      id: 'p1',
      name: 'Cây Sen Đá Ngọc Bích',
      price: 85000,
      imagePath: 'assets/sen1.jpg', 
    ),
    ProductModel(
      id: 'p2',
      name: 'Cây Lưỡi Hổ Thường',
      price: 120000,
      imagePath: 'assets/luoi_ho.jpg',
    ),
    ProductModel(
      id: 'p3',
      name: 'Cây Kim Tiền',
      price: 150000,
      imagePath: 'assets/kim_tien.jpg',
    ),
    ProductModel(
      id: 'p4',
      name: 'Cây Bàng Singapore',
      price: 250000,
      imagePath: 'assets/bang_singapore.jpg',
    ),
    // Thêm các sản phẩm khác để cuộn
    ProductModel(
      id: 'p5',
      name: 'Cây Trầu Bà Đế Vương',
      price: 110000,
      imagePath: 'assets/trau.jpg',
    ),
    ProductModel(
      id: 'p6',
      name: 'Cây Phát Lộc',
      price: 65000,
      imagePath: 'assets/phat_tai.jpg',
    ),
    ProductModel(
      id: 'p7',
      name: 'Cây Lan Ý',
      price: 180000,
      imagePath: 'assets/lan_y.jpg',
    ),
    ProductModel(
      id: 'p8',
      name: 'Cây Monstera',
      price: 320000,
      imagePath: 'assets/monstera.jpg',
    ),
  ];

  // Hàm định dạng tiền tệ
  String _formatCurrency(double price) {
    // Định dạng đơn giản: thêm dấu phẩy và đơn vị VND
    String formattedPrice = price.toStringAsFixed(0).replaceAllMapped(
          RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
          (Match m) => '${m[1]},',
        );
    return '$formattedPrice VNĐ';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('☘️ My Plant Shop'), // Tiêu đề theo ảnh mẫu
        backgroundColor: Colors.green, // Màu xanh lá cây đậm
        foregroundColor: Colors.white,
      ),
      body: Container(
        color: Colors.white,
        padding: const EdgeInsets.all(8.0),
        child: GridView.builder(
          padding: const EdgeInsets.all(8.0),
          itemCount: products.length,
          // Cấu hình GridView: 2 cột
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // 2 cột
            childAspectRatio: 0.75, // Tỷ lệ chiều rộng/chiều cao của mỗi item
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            return ProductItem(
              product: products[index],
              formatCurrency: _formatCurrency,
            );
          },
        ),
      ),
    );
  }
}

// --- Widget Card cho từng Sản phẩm (ProductItem) ---
class ProductItem extends StatelessWidget {
  final ProductModel product;
  final String Function(double) formatCurrency;

  const ProductItem({
    super.key,
    required this.product,
    required this.formatCurrency,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          // Khu vực Ảnh sản phẩm
          Expanded(
            child: Container(
              color: Colors.grey.shade50, // Nền trắng nhạt cho ảnh
              child: Image.asset(
                product.imagePath,
                fit: BoxFit.contain, // Hiển thị toàn bộ ảnh
                errorBuilder: (context, error, stackTrace) => Container(
                  color: Colors.grey.shade200,
                  alignment: Alignment.center,
                  child: const Icon(Icons.broken_image, color: Colors.grey, size: 40),
                ),
              ),
            ),
          ),

          // Khu vực thông tin và nút Mua
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  product.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  formatCurrency(product.price),
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                // Nút Mua ngay
                ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Đã thêm ${product.name} vào giỏ hàng!')),
                    );
                  },
                  icon: const Icon(Icons.shopping_cart, size: 18),
                  label: const Text('Mua ngay'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green.shade600, // Màu xanh lá cây nổi bật
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 35),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}