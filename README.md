# Flutter 基础组件演示项目

这是一个基于《Flutter实战》第三章的基础组件演示项目，展示了 Flutter 中常用的基础组件及其用法。

## 项目结构

```
chapter03/
├── lib/
│   ├── main.dart                  # 主入口，演示窗口布局
│   └── pages/
│       ├── text_page.dart           # 3.1 文本及样式
│       ├── button_page.dart         # 3.2 按钮
│       ├── image_icon_page.dart     # 3.3 图片及Icon
│       ├── radio_checkbox_page.dart # 3.4 单选开关和复选框
│       ├── input_form_page.dart     # 3.5 输入框及表单
│       └── progress_page.dart       # 3.6 进度指示器
├── README.md                       # 项目说明文档
└── 其他平台相关文件
```

## 运行项目

```bash
# 进入项目目录
cd chapter03

# 运行项目（Chrome）
flutter run -d chrome

# 运行项目（Windows）
flutter run -d windows
```

## 演示窗口布局

演示窗口采用类似文档网站的结构：

- **顶部导航栏**：显示项目标题
- **左侧导航栏**：使用 `NavigationRail` 组件，包含6个导航项
- **右侧内容区域**：显示当前章节的标题、描述和组件示例

---

## 3.1 文本及样式

### 实例程序来源

[Flutter实战·第二版 - 3.1 文本及样式](https://book.flutterchina.club/chapter3/text.html)

### 源码位置

- 主入口：[lib/main.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/main.dart)
- 文本页面：[lib/pages/text_page.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/pages/text_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter3_1_code.png) | ![运行效果](assets/images/chapter3_1_result.png) |

### 包含示例

1. **textAlign 属性** - 文本左对齐
2. **maxLines 和 overflow 属性** - 多行文本与溢出省略号处理
3. **textScaleFactor 属性** - 文本缩放（1.5倍）
4. **TextStyle** - 文本样式设置（蓝色、斜体、红色虚线下划线）
5. **TextSpan** - 富文本展示（多色文字组合）

### 核心代码

```dart
// 1. textAlign 属性 - 文本对齐
const Text(
  "Hello world",
  textAlign: TextAlign.left,
),

// 2. maxLines 和 overflow 属性 - 多行与溢出处理
Text(
  "Hello world! I'm Jack. " * 4,
  maxLines: 1,
  overflow: TextOverflow.ellipsis,
),

// 3. textScaleFactor 属性 - 文本缩放
const Text(
  "Hello world",
  textScaleFactor: 1.5,
),

// 4. TextStyle - 文本样式
const Text(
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

// 5. TextSpan - 富文本
RichText(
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
```

---

## 3.2 按钮

### 实例程序来源

[Flutter实战·第二版 - 3.2 按钮](https://book.flutterchina.club/chapter3/button.html)

### 源码位置

- 按钮页面：[lib/pages/button_page.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/pages/button_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter3_2_code.png) | ![运行效果](assets/images/chapter3_2_result.png) |

### 包含示例

1. **ElevatedButton** - 浮动按钮
2. **TextButton** - 文本按钮
3. **OutlinedButton** - 轮廓按钮
4. **IconButton** - 图标按钮（心形图标，红色）
5. **带图标的按钮**（发送、添加、分享）
6. **禁用状态按钮**
7. **自定义样式按钮**（绿色背景、白色文字、圆角）

### 核心代码

```dart
// 1. ElevatedButton - 浮动按钮
ElevatedButton(
  onPressed: () {},
  child: const Text('Elevated Button'),
),

// 2. TextButton - 文本按钮
TextButton(
  onPressed: () {},
  child: const Text('Text Button'),
),

// 3. OutlinedButton - 轮廓按钮
OutlinedButton(
  onPressed: () {},
  child: const Text('Outlined Button'),
),

// 4. IconButton - 图标按钮
IconButton(
  onPressed: () {},
  icon: const Icon(Icons.favorite),
  color: Colors.red,
),

// 5. 带图标的按钮
ElevatedButton.icon(
  onPressed: () {},
  icon: const Icon(Icons.send),
  label: const Text('发送'),
),

// 6. 禁用状态
ElevatedButton(
  onPressed: null,
  child: const Text('禁用的按钮'),
),

// 7. 自定义样式
ElevatedButton(
  onPressed: () {},
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8),
    ),
  ),
  child: const Text('自定义按钮'),
),
```

---

## 3.3 图片及Icon

### 实例程序来源

[Flutter实战·第二版 - 3.3 图片及Icon](https://book.flutterchina.club/chapter3/image.html)

### 源码位置

- 图片图标页面：[lib/pages/image_icon_page.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/pages/image_icon_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter3_3_code.png) | ![运行效果1](assets/images/chapter3_3_result1.png) ![运行效果2](assets/images/chapter3_3_result2.png) |

### 包含示例

1. **Image.network** - 网络图片（200x150）
2. **图片填充模式对比**（contain、cover、fill）
3. **圆角图片**（圆角半径12）
4. **Material Design 图标**（home、favorite、settings、email）
5. **自定义图标**（星星图标，黄色，带阴影）
6. **IconButton**（音量图标，48大小，蓝色）

### 核心代码

```dart
// 1. 网络图片
Image.network(
  'https://picsum.photos/200/150',
  width: 200,
  height: 150,
  fit: BoxFit.cover,
),

// 2. 图片填充模式对比
Image.network(
  'https://picsum.photos/100/100',
  width: 100,
  height: 100,
  fit: BoxFit.contain, // cover, fill
),

// 3. 圆角图片
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: Image.network(
    'https://picsum.photos/200/150',
    width: 200,
    height: 150,
    fit: BoxFit.cover,
  ),
),

// 4. Material Design 图标
Icon(Icons.home, size: 40, color: Colors.blue),
Icon(Icons.favorite, size: 40, color: Colors.red),

// 5. 自定义图标（带阴影）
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

// 6. IconButton
IconButton(
  icon: const Icon(Icons.volume_up),
  iconSize: 48,
  color: Colors.blue,
  onPressed: () {},
),
```

---

## 3.4 单选开关和复选框

### 实例程序来源

[Flutter实战·第二版 - 3.4 单选开关和复选框](https://book.flutterchina.club/chapter3/switch_checkbox.html)

### 源码位置

- 单选复选框页面：[lib/pages/radio_checkbox_page.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/pages/radio_checkbox_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter3_4_code.png) | ![运行效果1](assets/images/chapter3_4_result1.png) ![运行效果2](assets/images/chapter3_4_result2.png) |

### 包含示例

1. **RadioListTile** - 性别选择（男/女）
2. **自定义 Radio**（绿色选中状态）
3. **CheckboxListTile** - 同意协议
4. **多选爱好**（阅读、运动、音乐）
5. **SwitchListTile** - 开启通知（蓝色）
6. **自定义 Switch**（深色模式开关）

### 核心代码

```dart
// 1. RadioListTile - 单选框
RadioListTile(
  title: const Text('男'),
  value: 'male',
  groupValue: _selectedGender,
  onChanged: (value) {
    setState(() { _selectedGender = value; });
  },
),

// 2. 自定义 Radio
Radio(
  value: 'option1',
  groupValue: _selectedGender,
  onChanged: (value) {},
  activeColor: Colors.green,
  fillColor: MaterialStateProperty.all(Colors.green),
),

// 3. CheckboxListTile - 复选框
CheckboxListTile(
  title: const Text('同意协议'),
  value: _isChecked,
  onChanged: (value) {
    setState(() { _isChecked = value ?? false; });
  },
  controlAffinity: ListTileControlAffinity.leading,
),

// 4. SwitchListTile - 开关
SwitchListTile(
  title: const Text('开启通知'),
  value: _isSwitched,
  onChanged: (value) {
    setState(() { _isSwitched = value; });
  },
  activeColor: Colors.blue,
  activeTrackColor: Colors.lightBlueAccent,
),

// 5. 自定义 Switch
Switch(
  value: _isSwitched,
  onChanged: (value) {
    setState(() { _isSwitched = value; });
  },
  inactiveThumbColor: Colors.grey,
  inactiveTrackColor: Colors.grey[300],
),
```

---

## 3.5 输入框及表单

### 实例程序来源

[Flutter实战·第二版 - 3.5 输入框及表单](https://book.flutterchina.club/chapter3/input.html)

### 源码位置

- 输入表单页面：[lib/pages/input_form_page.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/pages/input_form_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter3_5_code.png) | ![运行效果](assets/images/chapter3_5_result.png) |

### 包含示例

1. **TextField** - 用户名输入框（带图标）
2. **密码输入框**（带密码可见切换）
3. **邮箱输入框**（email键盘）
4. **数字输入框**（number键盘）
5. **Form + TextFormField** - 表单验证（邮箱格式、密码长度）

### 核心代码

```dart
// 1. 用户名输入框
TextField(
  decoration: const InputDecoration(
    labelText: '用户名',
    hintText: '请输入用户名',
    prefixIcon: Icon(Icons.person),
    border: OutlineInputBorder(),
  ),
),

// 2. 密码输入框（带可见切换）
TextField(
  obscureText: _obscureText,
  decoration: InputDecoration(
    labelText: '密码',
    hintText: '请输入密码',
    prefixIcon: const Icon(Icons.lock),
    suffixIcon: IconButton(
      icon: Icon(
        _obscureText ? Icons.visibility : Icons.visibility_off,
      ),
      onPressed: () {
        setState(() { _obscureText = !_obscureText; });
      },
    ),
    border: const OutlineInputBorder(),
  ),
),

// 3. 邮箱输入框
TextField(
  keyboardType: TextInputType.emailAddress,
  decoration: const InputDecoration(
    labelText: '邮箱',
    hintText: '请输入邮箱地址',
    prefixIcon: Icon(Icons.email),
    border: OutlineInputBorder(),
  ),
),

// 4. 数字输入框
TextField(
  keyboardType: TextInputType.number,
  decoration: const InputDecoration(
    labelText: '年龄',
    hintText: '请输入年龄',
    prefixIcon: Icon(Icons.numbers),
    border: OutlineInputBorder(),
  ),
),

// 5. 表单验证
Form(
  key: _formKey,
  child: Column(
    children: [
      TextFormField(
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          labelText: '邮箱',
          hintText: '请输入邮箱',
          border: OutlineInputBorder(),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return '请输入邮箱';
          }
          final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
          if (!emailRegex.hasMatch(value)) {
            return '请输入有效的邮箱地址';
          }
          return null;
        },
      ),
      ElevatedButton(
        onPressed: _submitForm,
        child: const Text('提交'),
      ),
    ],
  ),
),
```

---

## 3.6 进度指示器

### 实例程序来源

[Flutter实战·第二版 - 3.6 进度指示器](https://book.flutterchina.club/chapter3/progress.html)

### 源码位置

- 进度页面：[lib/pages/progress_page.dart](https://github.com/vito67291-bot/chapter03/blob/master/lib/pages/progress_page.dart)

### 演示效果

| 代码截图 | 运行效果 |
|----------|----------|
| ![代码截图](assets/images/chapter3_6_code.png) | ![运行效果](assets/images/chapter3_6_result.png) |

### 包含示例

1. **LinearProgressIndicator** - 不确定进度
2. **LinearProgressIndicator** - 确定进度（可点击开始）
3. **LinearProgressIndicator** - 自定义颜色（橙色）
4. **CircularProgressIndicator** - 不确定进度
5. **CircularProgressIndicator** - 确定进度（绿色）
6. **CircularProgressIndicator** - 自定义大小和颜色（紫色、红色）
7. **动画进度指示器**（循环动画）

### 核心代码

```dart
// 1. 线性进度条（不确定）
const LinearProgressIndicator();

// 2. 线性进度条（确定）
LinearProgressIndicator(
  value: _progress,
  backgroundColor: Colors.grey[200],
  color: Colors.blue,
),

// 3. 线性进度条（自定义颜色）
LinearProgressIndicator(
  value: 0.6,
  backgroundColor: Colors.yellow[200],
  color: Colors.orange,
  minHeight: 12,
),

// 4. 圆形进度条（不确定）
const CircularProgressIndicator();

// 5. 圆形进度条（确定）
CircularProgressIndicator(
  value: 0.7,
  backgroundColor: Colors.grey[200],
  valueColor: const AlwaysStoppedAnimation<Color>(Colors.green),
),

// 6. 圆形进度条（自定义大小和颜色）
CircularProgressIndicator(
  value: 0.5,
  strokeWidth: 8,
  backgroundColor: Colors.purple[200],
  valueColor: const AlwaysStoppedAnimation<Color>(Colors.purple),
),

// 7. 动画进度指示器
AnimatedBuilder(
  animation: _animation,
  builder: (context, child) {
    return CircularProgressIndicator(
      value: _animation.value,
      strokeWidth: 6,
    );
  },
),
```

---

## 使用的 Flutter 版本

本项目使用 Flutter 3.x 版本开发。

## 参考文档

本项目基于《Flutter实战》第三章内容：[https://book.flutterchina.club/chapter3/](https://book.flutterchina.club/chapter3/)

## 作者

Created for Flutter learning purposes.
