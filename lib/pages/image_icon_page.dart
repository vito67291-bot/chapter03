import 'package:flutter/material.dart';

class ImageIconPage extends StatelessWidget {
  const ImageIconPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '3.3.1 Image 组件',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 从网络加载图片',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Image.network(
            'https://picsum.photos/200/150',
            width: 200,
            height: 150,
            fit: BoxFit.cover,
          ),
          const SizedBox(height: 16),

          const Text(
            '2. 图片填充模式',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Image.network(
                'https://picsum.photos/100/100',
                width: 100,
                height: 100,
                fit: BoxFit.contain,
              ),
              const SizedBox(width: 8),
              Image.network(
                'https://picsum.photos/100/100',
                width: 100,
                height: 100,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 8),
              Image.network(
                'https://picsum.photos/100/100',
                width: 100,
                height: 100,
                fit: BoxFit.fill,
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            '3. 带边框和圆角的图片',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              'https://picsum.photos/200/150',
              width: 200,
              height: 150,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 16),

          const Text(
            '3.3.2 Icon 组件',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. Material Design 图标',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            children: const [
              Icon(Icons.home, size: 40, color: Colors.blue),
              SizedBox(width: 16),
              Icon(Icons.favorite, size: 40, color: Colors.red),
              SizedBox(width: 16),
              Icon(Icons.settings, size: 40, color: Colors.grey),
              SizedBox(width: 16),
              Icon(Icons.email, size: 40, color: Colors.green),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            '2. 自定义图标大小和颜色',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          const Icon(
            Icons.star,
            size: 60,
            color: Colors.yellow,
            shadows: [
              Shadow(
                color: Colors.orange,
                blurRadius: 2,
                offset: Offset(1, 1),
              ),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            '3. IconButton 带图标按钮',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          IconButton(
            icon: const Icon(Icons.volume_up),
            iconSize: 48,
            color: Colors.blue,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
