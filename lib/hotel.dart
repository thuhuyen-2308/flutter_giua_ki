import 'package:flutter/material.dart';

class Hotel {
  final String name;
  final String location;
  final double rating;
  final int reviews;
  final String price;
  final String info;
  final String imagePath;
  final bool hasBreakfast;

  const Hotel({
    required this.name,
    required this.location,
    required this.rating,
    required this.reviews,
    required this.price,
    required this.info,
    required this.imagePath,
    required this.hasBreakfast,
  });
}

// --- Màn hình Chi tiết Bài 2 ---
class HotelListScreen extends StatelessWidget {
  const HotelListScreen({super.key});

  // Dữ liệu giả lập cho Khách sạn (4 mục theo ảnh mẫu)
  final List<Hotel> hotels = const [
    Hotel(
      name: 'Golden Sunshine Resort',
      location: 'Huế - Cách bạn 0,6km',
      rating: 9.7,
      reviews: 12,
      price: 'US\$180',
      info: '1 biệt thự/phòng khách sạn: 3 giường',
      imagePath: 'assets/1.jpg', // Cần có ảnh trong assets
      hasBreakfast: true,
    ),
    Hotel(
      name: 'Ocean Breaze Hotel',
      location: 'Huế - Cách bạn 2,5km',
      rating: 9.0,
      reviews: 55,
      price: 'US\$95',
      info: '1 phòng khách sạn: 2 giường',
      imagePath: 'assets/2.jpg',
      hasBreakfast: true,
    ),
    Hotel(
      name: 'Mountain Crest Lodge',
      location: 'Củ Chi - Cách bạn 1,5km',
      rating: 8.5,
      reviews: 15,
      price: 'US\$90',
      info: '1 biệt thự nguyên căn - 1.800 m²',
      imagePath: 'assets/3.jpg',
      hasBreakfast: true,
    ),
    Hotel(
      name: 'Palm Springs Retreat',
      location: 'Huế - Cách bạn 2,4km',
      rating: 8.9,
      reviews: 15,
      price: 'US\$120',
      info: '1 phòng khách sạn: 1 giường',
      imagePath: 'assets/palm.jpg',
      hasBreakfast: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 2: Giao diện Hotel List'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(48.0),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 8.0, left: 16.0, right: 16.0),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const TextField(
                      decoration: InputDecoration(
                        hintText: 'Xung quanh vị trí hiện tại',
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                      ),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.location_on, color: Colors.white),
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        color: Colors.grey[50],
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '6 chỗ nghỉ',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Row(
                    children: [
                      _buildFilterChip(Icons.swap_vert, 'Sắp xếp'),
                      _buildFilterChip(Icons.filter_list, 'Lọc'),
                      _buildFilterChip(Icons.map, 'Bản đồ'),
                    ],
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: hotels.length,
                itemBuilder: (context, index) {
                  return HotelCard(hotel: hotels[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterChip(IconData icon, String label) {
    return Padding(
      padding: const EdgeInsets.only(left: 10.0),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.black54),
          const SizedBox(width: 4),
          Text(label, style: const TextStyle(fontSize: 14, color: Colors.black54)),
        ],
      ),
    );
  }
}

// --- Widget Card Tùy chỉnh cho Khách sạn ---
class HotelCard extends StatelessWidget {
  final Hotel hotel;
  const HotelCard({super.key, required this.hotel});

  // Hàm tạo Rating Stars
  Widget _buildStars(double rating) {
    int fullStars = rating ~/ 2; 
    String ratingText;

    if (rating >= 9.0) {
      ratingText = 'Exceptional';
    } else if (rating >= 8.5) {
      ratingText = 'Rất tốt';
    } else if (rating >= 8.0) {
      ratingText = 'Wonderful';
    } else {
      ratingText = 'Tốt';
    }

    return Row(
      children: [
        Text(
          hotel.rating.toString(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E88E5), 
            fontSize: 14,
          ),
        ),
        const SizedBox(width: 5),
        const Icon(Icons.star, color: Colors.amber, size: 14),
        const Icon(Icons.star, color: Colors.amber, size: 14),
        const Icon(Icons.star, color: Colors.amber, size: 14),
        const Icon(Icons.star, color: Colors.amber, size: 14),
        const Icon(Icons.star_half, color: Colors.amber, size: 14),
        const SizedBox(width: 5),
        Text(
          '$ratingText · ${hotel.reviews} đánh giá',
          style: const TextStyle(fontSize: 13, color: Colors.grey),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.0)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cột Ảnh và Bao bữa sáng
            SizedBox(
              width: 120,
              height: 120,
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8.0),
                    child: Image.asset(
                      hotel.imagePath, 
                      fit: BoxFit.cover,
                      width: 120,
                      height: 120,
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: Colors.grey.shade200,
                        alignment: Alignment.center,
                        child: const Icon(Icons.image_not_supported, color: Colors.grey),
                      ),
                    ),
                  ),
                  if (hotel.hasBreakfast)
                    Positioned(
                      top: 8,
                      left: 0,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          'Bao bữa sáng',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            
            // Cột Nội dung
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          hotel.name,
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(Icons.favorite_border, color: Colors.grey),
                    ],
                  ),
                  _buildStars(hotel.rating),
                  const SizedBox(height: 5),
                  Text(
                    hotel.location,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    hotel.info,
                    style: const TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 8),
                  
                  // Hàng Giá và Nút
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Đã bao gồm thuế/phí',
                            style: TextStyle(fontSize: 11, color: Colors.grey),
                          ),
                          Text(
                            hotel.price,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Đặt phòng ${hotel.name}')),
                          );
                        },
                        icon: const Icon(Icons.local_hotel, size: 18),
                        label: const Text('Đặt phòng'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}