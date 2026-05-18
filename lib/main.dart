import 'package:flutter/material.dart';
import 'pages/text_page.dart';
import 'pages/button_page.dart';
import 'pages/image_icon_page.dart';
import 'pages/radio_checkbox_page.dart';
import 'pages/input_form_page.dart';
import 'pages/progress_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter 基础组件演示',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home: const DemoWindow(),
    );
  }
}

class DemoWindow extends StatefulWidget {
  const DemoWindow({super.key});

  @override
  State<DemoWindow> createState() => _DemoWindowState();
}

class _DemoWindowState extends State<DemoWindow> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    TextPage(),
    ButtonPage(),
    ImageIconPage(),
    RadioCheckboxPage(),
    InputFormPage(),
    ProgressPage(),
  ];

  final List<String> _titles = [
    '3.1 文本及样式',
    '3.2 按钮',
    '3.3 图片及Icon',
    '3.4 单选开关和复选框',
    '3.5 输入框及表单',
    '3.6 进度指示器',
  ];

  final List<String> _descriptions = [
    'Text、TextStyle、TextSpan 组件的使用',
    'ElevatedButton、TextButton、OutlinedButton 等',
    'Image 和 Icon 组件的使用',
    'Radio、Checkbox、Switch 组件',
    'TextField 和 Form 表单验证',
    'LinearProgressIndicator 和 CircularProgressIndicator',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Flutter 实战：第三章 基础组件'),
        backgroundColor: Colors.blue[700],
        foregroundColor: Colors.white,
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.text_fields),
                selectedIcon: Icon(Icons.text_fields),
                label: Text('文本'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.radio_button_checked),
                selectedIcon: Icon(Icons.radio_button_checked),
                label: Text('按钮'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.image),
                selectedIcon: Icon(Icons.image),
                label: Text('图片'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.check_box),
                selectedIcon: Icon(Icons.check_box),
                label: Text('选择'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.input),
                selectedIcon: Icon(Icons.input),
                label: Text('输入'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.refresh),
                selectedIcon: Icon(Icons.refresh),
                label: Text('进度'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    border: const Border(bottom: BorderSide(color: Colors.grey)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _titles[_selectedIndex],
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _descriptions[_selectedIndex],
                        style: TextStyle(
                          color: Colors.grey[600],
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: _pages[_selectedIndex],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
