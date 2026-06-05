import 'dart:async';
import 'dart:js_interop';
import 'dart:typed_data';

import 'package:web/web.dart';

import 'picked_excel_file.dart';

Future<PickedExcelFile?> pickExcelFile() {
  final completer = Completer<PickedExcelFile?>();
  final input = HTMLInputElement()
    ..type = 'file'
    ..accept = '.xlsx,.xls';

  input.addEventListener(
    'change',
    ((Event event) {
      final files = input.files;
      if (files == null || files.length == 0) {
        completer.complete(null);
        return;
      }

      final file = files.item(0);
      if (file == null) {
        completer.complete(null);
        return;
      }

      final reader = FileReader();
      reader.addEventListener(
        'load',
        ((Event event) {
          final result = reader.result;
          if (result == null) {
            completer.complete(null);
            return;
          }

          final buffer = (result as JSArrayBuffer).toDart;
          completer.complete(
            PickedExcelFile(
              name: file.name,
              bytes: Uint8List.view(buffer),
            ),
          );
        }).toJS,
      );
      reader.addEventListener(
        'error',
        ((Event event) {
          completer.completeError(Exception('Khong doc duoc file Excel'));
        }).toJS,
      );
      reader.readAsArrayBuffer(file);
    }).toJS,
  );

  input.click();
  return completer.future;
}
