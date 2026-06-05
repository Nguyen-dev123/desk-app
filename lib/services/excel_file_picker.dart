import 'picked_excel_file.dart';
import 'excel_file_picker_stub.dart'
    if (dart.library.io) 'excel_file_picker_io.dart'
    if (dart.library.html) 'excel_file_picker_web.dart' as picker;

Future<PickedExcelFile?> pickExcelFile() => picker.pickExcelFile();
