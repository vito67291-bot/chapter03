import 'package:flutter/material.dart';

class TextPage extends StatelessWidget {
  const TextPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '3.1.1 Text',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. textAlign 属性 - 文本对齐',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(8),
            child: const Text(
              "Hello world",
              textAlign: TextAlign.left,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '2. maxLines 和 overflow 属性 - 多行与溢出处理',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(8),
            child: Text(
              "Hello world! I'm Jack. " * 4,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '3. textScaleFactor 属性 - 文本缩放',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(8),
            child: const Text(
              "Hello world",
              textScaleFactor: 1.5,
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '4. TextStyle - 文本样式',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(8),
            child: const Text(
              "这是带有样式的文本",
              style: TextStyle(
                color: Colors.blue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontStyle: FontStyle.italic,
                decoration: TextDecoration.underline,
                decorationColor: Colors.red,
                decorationStyle: TextDecorationStyle.dashed,
              ),
            ),
          ),

          const SizedBox(height: 24),

          const Text(
            '5. TextSpan - 富文本',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Container(
            color: Colors.grey[100],
            padding: const EdgeInsets.all(8),
            child: RichText(
              text: const TextSpan(
                children: [
                  TextSpan(
                    text: 'Hello ',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  TextSpan(
                    text: 'world',
                    style: TextStyle(
                      color: Colors.blue,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextSpan(
                    text: '!',
                    style: TextStyle(color: Colors.red, fontSize: 16),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
