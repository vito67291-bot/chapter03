import 'package:flutter/material.dart';

class ProgressPage extends StatefulWidget {
  const ProgressPage({super.key});

  @override
  State<ProgressPage> createState() => _ProgressPageState();
}

class _ProgressPageState extends State<ProgressPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _animation;
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _animation = Tween<double>(begin: 0.0, end: 1.0).animate(_animationController);
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _startProgress() {
    setState(() {
      _progress = 0.0;
    });
    Future.delayed(const Duration(milliseconds: 100), () {
      setState(() {
        _progress = 0.7;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '3.6.1 LinearProgressIndicator - 线性进度条',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 不确定进度',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const LinearProgressIndicator(),
          const SizedBox(height: 16),

          const Text(
            '2. 确定进度',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Column(
            children: [
              LinearProgressIndicator(
                value: _progress,
                backgroundColor: Colors.grey[200],
                color: Colors.blue,
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: _startProgress,
                child: const Text('开始加载'),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            '3. 自定义颜色',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: 0.6,
            backgroundColor: Colors.yellow[200],
            color: Colors.orange,
            minHeight: 12,
          ),
          const SizedBox(height: 16),

          const Text(
            '3.6.2 CircularProgressIndicator - 圆形进度条',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 不确定进度',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const Center(
            child: CircularProgressIndicator(),
          ),
          const SizedBox(height: 16),

          const Text(
            '2. 确定进度',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Center(
            child: CircularProgressIndicator(
              value: 0.7,
              backgroundColor: Colors.grey[200],
              valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            '3. 自定义大小和颜色',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(
                value: 0.5,
                strokeWidth: 8,
                backgroundColor: Colors.purple[200],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.purple),
              ),
              const SizedBox(width: 16),
              CircularProgressIndicator(
                value: 0.8,
                strokeWidth: 4,
                backgroundColor: Colors.red[200],
                valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            '3.6.3 动画进度指示器',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 旋转动画',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Center(
            child: AnimatedBuilder(
              animation: _animation,
              builder: (context, child) {
                return CircularProgressIndicator(
                  value: _animation.value,
                  strokeWidth: 6,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
