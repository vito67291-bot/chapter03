import 'package:flutter/material.dart';

class RadioCheckboxPage extends StatefulWidget {
  const RadioCheckboxPage({super.key});

  @override
  State<RadioCheckboxPage> createState() => _RadioCheckboxPageState();
}

class _RadioCheckboxPageState extends State<RadioCheckboxPage> {
  String? _selectedGender = 'male';
  bool _isChecked = false;
  bool _isSwitched = false;
  final List<String> _hobbies = ['阅读', '运动', '音乐'];
  final List<String> _selectedHobbies = [];

  void _toggleHobby(String hobby) {
    setState(() {
      if (_selectedHobbies.contains(hobby)) {
        _selectedHobbies.remove(hobby);
      } else {
        _selectedHobbies.add(hobby);
      }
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
            '3.4.1 Radio - 单选框',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 性别选择',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          RadioListTile(
            title: const Text('男'),
            value: 'male',
            groupValue: _selectedGender,
            onChanged: (value) {
              setState(() {
                _selectedGender = value;
              });
            },
          ),
          RadioListTile(
            title: const Text('女'),
            value: 'female',
            groupValue: _selectedGender,
            onChanged: (value) {
              setState(() {
                _selectedGender = value;
              });
            },
          ),
          const SizedBox(height: 16),

          const Text(
            '2. 自定义 Radio',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Radio(
                value: 'option1',
                groupValue: _selectedGender,
                onChanged: (value) {},
                activeColor: Colors.green,
                fillColor: MaterialStateProperty.all(Colors.green),
              ),
              const Text('选项一'),
            ],
          ),
          const SizedBox(height: 16),

          const Text(
            '3.4.2 Checkbox - 复选框',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 单个复选框',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          CheckboxListTile(
            title: const Text('同意协议'),
            value: _isChecked,
            onChanged: (value) {
              setState(() {
                _isChecked = value ?? false;
              });
            },
            controlAffinity: ListTileControlAffinity.leading,
          ),
          const SizedBox(height: 16),

          const Text(
            '2. 多选爱好',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Column(
            children: _hobbies.map((hobby) {
              return CheckboxListTile(
                title: Text(hobby),
                value: _selectedHobbies.contains(hobby),
                onChanged: (value) {
                  _toggleHobby(hobby);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),

          const Text(
            '3.4.3 Switch - 开关',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          const Text(
            '1. 基本开关',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('开启通知'),
            value: _isSwitched,
            onChanged: (value) {
              setState(() {
                _isSwitched = value;
              });
            },
            activeColor: Colors.blue,
            activeTrackColor: Colors.lightBlueAccent,
          ),
          const SizedBox(height: 16),

          const Text(
            '2. 自定义开关颜色',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              const Text('深色模式'),
              Switch(
                value: _isSwitched,
                onChanged: (value) {
                  setState(() {
                    _isSwitched = value;
                  });
                },
                inactiveThumbColor: Colors.grey,
                inactiveTrackColor: Colors.grey[300],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
