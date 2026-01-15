import 'dart:io';

main(List<String> args) {
  final path = args.isEmpty ? '.' : args.first;
  // absolute可以确保拿到的是完整的路径
  Directory root = Directory(path).absolute;

  print('${root.path}\n');
  printTree(root, '');
}

printTree(Directory dir, String prefix) {
  // followLinks：防止符号链接死循环
  final List<FileSystemEntity> entities = dir.listSync(followLinks: false);

  for (int i = 0; i < entities.length; i++) {
    final entity = entities[i];
    // 这是为了区分├──（后面还有）; └──（最后一个）
    final isLast = i == entities.length - 1;

    final branch = isLast ? '└── ' : '├── ';
    print('$prefix$branch${entity.path.split(Platform.pathSeparator).last}');

    if (entity is Directory) {
      // 如果当前是最后一个则后续不再画竖线
      final nextPrefix = prefix + (isLast ? '    ' : '│   ');
      printTree(entity, nextPrefix);
    }
  }
}
