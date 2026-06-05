import 'dart:typed_data';

class PickedExcelFile {
  const PickedExcelFile({
    required this.name,
    required this.bytes,
    this.path,
  });

  final String name;
  final Uint8List bytes;
  final String? path;
}
