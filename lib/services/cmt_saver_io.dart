import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as path;

Future<String> saveCmtFile(String fileName, String content) async {
  final directory = _defaultOutputDirectory();
  final filePath = path.join(directory.path, fileName);
  final file = File(filePath);

  await file.writeAsString(content, encoding: utf8);

  return filePath;
}

Directory _defaultOutputDirectory() {
  final home = Platform.environment['USERPROFILE'] ??
      Platform.environment['HOME'] ??
      Directory.current.path;
  final downloads = Directory(path.join(home, 'Downloads'));

  if (downloads.existsSync()) {
    return downloads;
  }

  return Directory(home);
}
