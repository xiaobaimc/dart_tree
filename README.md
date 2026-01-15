# 📂 Dart Tree - 简易终端目录树查看工具 🌳

一个 Dart 小工具，在终端里快速查看文件夹的树状结构


## ✨ 效果预览

```
project_folder/

├──  packages
│   ├── flutter_bloc_example
│   └── riverpod_clean_architecture
├──  lib
│   ├── core
│   ├── features
│   └── main.dart
├── test
└── pubspec.yaml
```

## 🚀 快速开始

```bash
# 直接运行
dart run tree.dart

# 也可以指定路径
dart run tree.dart /path/to/your/folder
dart run tree.dart ~/Desktop/my_project
dart run tree.dart .
```

## ⚡ 使用示例

```bash
# 查看当前目录
dart run tree.dart

# 查看特定文件夹
dart run tree.dart src
```

## 🛠️ 编译

```bash
dart compile exe tree.dart -o tree
```
