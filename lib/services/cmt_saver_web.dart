import 'dart:convert';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart';

Future<String> saveCmtFile(String fileName, String content) async {
  final bytes = Uint8List.fromList(utf8.encode(content));
  final blob = Blob(
    [bytes.toJS].toJS,
    BlobPropertyBag(type: 'text/plain;charset=utf-8'),
  );
  final url = URL.createObjectURL(blob);

  HTMLAnchorElement()
    ..href = url
    ..target = 'blank'
    ..download = fileName
    ..click();

  URL.revokeObjectURL(url);

  return fileName;
}
