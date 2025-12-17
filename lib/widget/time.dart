import 'package:flutter/material.dart';
import 'dart:async';

class TimerApp extends StatefulWidget {
  const TimerApp({super.key});

  @override
  State<TimerApp> createState() => _TimerAppState();
}

class _TimerAppState extends State<TimerApp> {
  Timer? _timer;
  int _startSeconds = 100; // Giá trị mặc định 100
  int _currentSeconds = 100;
  bool _isRunning = false;

  final TextEditingController _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = _startSeconds.toString();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _startTimer() {
    if (_isRunning || _currentSeconds <= 0) return;

    setState(() {
      _isRunning = true;
    });

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_currentSeconds < 1) {
        timer.cancel();
        setState(() {
          _isRunning = false;
        });
        // Hiển thị thông báo khi hết giờ
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Hết giờ!")),
        );
      } else {
        setState(() {
          _currentSeconds--;
        });
      }
    });
  }

  void _resetTimer() {
    _timer?.cancel();
    setState(() {
      _isRunning = false;
      _startSeconds = int.tryParse(_controller.text) ?? 100;
      _currentSeconds = _startSeconds;
    });
  }

  // Định dạng giây thành MM:SS
  String _formatTime(int totalSeconds) {
    final int minutes = totalSeconds ~/ 60;
    final int seconds = totalSeconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Nhập số giây cần đếm:',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 10),
            // Input nhập số giây
            SizedBox(
              width: 200,
              child: TextField(
                controller: _controller,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                  contentPadding: const EdgeInsets.symmetric(vertical: 15),
                ),
                style: const TextStyle(fontSize: 24),
                onChanged: (value) {
                  _resetTimer();
                },
              ),
            ),
            const SizedBox(height: 30),
            // Hiển thị thời gian
            Text(
              _formatTime(_currentSeconds), //
              style: TextStyle(
                fontSize: 70,
                fontWeight: FontWeight.w300,
                color: Theme.of(context).primaryColor, // Màu tím
              ),
            ),
            const SizedBox(height: 50),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Nút Bắt đầu
                ElevatedButton.icon(
                  onPressed: _startTimer,
                  icon: Icon(_isRunning ? Icons.pause : Icons.play_arrow),
                  label: Text(_isRunning ? 'Tạm dừng' : 'Bắt đầu'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    foregroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
                const SizedBox(width: 20),
                // Nút Đặt lại
                ElevatedButton.icon(
                  onPressed: _resetTimer,
                  icon: const Icon(Icons.restart_alt),
                  label: const Text('Đặt lại'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                    foregroundColor: Theme.of(context).primaryColor,
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}