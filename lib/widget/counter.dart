import 'package:flutter/material.dart';

class CounterApp extends StatefulWidget {
  const CounterApp({super.key});

  @override
  State<CounterApp> createState() => _CounterAppState();
}

class _CounterAppState extends State<CounterApp> {
  int _counter = 12; // Giá trị ban đầu: 12

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0; // Đặt lại về 0
    });
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          const Text(
            'Giá trị hiện tại:',
            style: TextStyle(fontSize: 20, color: Colors.grey),
          ),
          Text(
            '$_counter',
            style: TextStyle(
              fontSize: 60,
              fontWeight: FontWeight.bold,
              color: Colors.blue.shade800, // Màu xanh
            ),
          ),
          const SizedBox(height: 50),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Nút GIẢM (Màu đỏ)
              ElevatedButton.icon(
                onPressed: _decrementCounter,
                icon: const Icon(Icons.arrow_downward, size: 18),
                label: const Text('Giảm'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
              const SizedBox(width: 15),
              // Nút ĐẶT LẠI (Màu xanh dương)
              ElevatedButton.icon(
                onPressed: _resetCounter,
                icon: const Icon(Icons.restart_alt, size: 18),
                label: const Text('Đặt lại'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
              const SizedBox(width: 15),
              // Nút TĂNG (Màu xanh lá)
              ElevatedButton.icon(
                onPressed: _incrementCounter,
                icon: const Icon(Icons.arrow_upward, size: 18),
                label: const Text('Tăng'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}