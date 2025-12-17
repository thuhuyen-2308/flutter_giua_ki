import 'package:btth_giuaki/widget/color.dart';
import 'package:btth_giuaki/widget/counter.dart';
import 'package:btth_giuaki/widget/time.dart';
import 'package:flutter/material.dart';


class StatefulWidgetScreen extends StatefulWidget {
  const StatefulWidgetScreen({super.key});

  @override
  State<StatefulWidgetScreen> createState() => _StatefulWidgetScreenState();
}

class _StatefulWidgetScreenState extends State<StatefulWidgetScreen> with SingleTickerProviderStateMixin {
  // Tổng số tab
  static const int totalTabs = 3; 
  
  // TabController để kiểm soát việc chuyển đổi
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    // Khởi tạo TabController
    _tabController = TabController(length: totalTabs, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  // Hàm chuyển tab sang phải (Tăng index)
  void _nextTab() {
    setState(() {
      if (_tabController.index < totalTabs - 1) {
        _tabController.animateTo(_tabController.index + 1);
      } else {
        // Quay lại tab đầu tiên nếu đang ở cuối
        _tabController.animateTo(0); 
      }
    });
  }

  // Hàm chuyển tab sang trái (Giảm index)
  void _previousTab() {
    setState(() {
      if (_tabController.index > 0) {
        _tabController.animateTo(_tabController.index - 1);
      } else {
        // Chuyển đến tab cuối cùng nếu đang ở đầu
        _tabController.animateTo(totalTabs - 1); 
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Bài 3: Luyện tập StatefulWidget'),
        bottom: TabBar(
          controller: _tabController, // Gắn Controller đã tạo
          tabs: const [
            Tab(icon: Icon(Icons.calculate), text: 'Đếm số'),
            Tab(icon: Icon(Icons.color_lens), text: 'Đổi màu'),
            Tab(icon: Icon(Icons.timer), text: 'Đếm ngược'),
          ],
          indicatorColor: Colors.white,
          labelColor: Colors.white,
        ),
      ),
      
      body: TabBarView(
        controller: _tabController, // Gắn Controller vào TabBarView
        children: const [
          CounterApp(),
          ColorChangeApp(),
          TimerApp()
        ],
      ),
      
      // Thêm Navigation Buttons (Mũi tên) ở cuối Body
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: <Widget>[
            // Nút Mũi tên TRÁI
            TextButton.icon(
              onPressed: _previousTab,
              icon: const Icon(Icons.arrow_back_ios, size: 18),
              label: const Text('Bài trước'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.deepPurple,
              ),
            ),
            
            // Dòng chia
            Container(
              height: 20,
              width: 1,
              color: Colors.grey.shade300,
            ),

            // Nút Mũi tên PHẢI
            TextButton.icon(
              onPressed: _nextTab,
              icon: const Icon(Icons.arrow_forward_ios, size: 18),
              label: const Text('Bài tiếp'),
              style: TextButton.styleFrom(
                foregroundColor: Colors.deepPurple,
              ),
            ),
          ],
        ),
      ),
    );
  }
}