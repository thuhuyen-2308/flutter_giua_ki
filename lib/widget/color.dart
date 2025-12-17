import 'package:flutter/material.dart';
import 'dart:math';

class ColorChangeApp extends StatefulWidget {
  const ColorChangeApp({super.key});

  @override
  State<ColorChangeApp> createState() => _ColorChangeAppState();
}

class _ColorChangeAppState extends State<ColorChangeApp> {
  Color _currentColor = Colors.blue.shade900; // Màu ban đầu: Xanh đậm
  String _colorName = "Xanh dương";

  // Danh sách các màu để chuyển đổi
  final List<Map<String, dynamic>> colorList = [
    {"name": "Xanh dương", "color": Colors.blue.shade900},
    {"name": "Đỏ", "color": Colors.red.shade900},
    {"name": "Xanh lá", "color": Colors.green.shade900},
    {"name": "Tím", "color": Colors.purple.shade900},
    {"name": "Cam", "color": Colors.deepOrange.shade900},
  ];

  void _changeColor() {
    setState(() {
      // Chọn một màu ngẫu nhiên khác màu hiện tại
      int newIndex;
      do {
        newIndex = Random().nextInt(colorList.length);
      } while (colorList[newIndex]["color"] == _currentColor);

      _currentColor = colorList[newIndex]["color"];
      _colorName = colorList[newIndex]["name"];
    });
  }

  void _resetColor() {
    setState(() {
      _currentColor = Colors.blue.shade900;
      _colorName = "Xanh dương";
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      color: _currentColor,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              'Màu hiện tại: $_colorName',
              style: const TextStyle(
                fontSize: 22,
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Change Color
                ElevatedButton(
                  onPressed: _changeColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.blue.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Colors.blue.shade600),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: const Text('Change Color'),
                ),
                const SizedBox(width: 15),
                // Nút Reset Color
                ElevatedButton(
                  onPressed: _resetColor,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.red.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                      side: BorderSide(color: Colors.red.shade600),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                  child: const Text('Reset Color'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}