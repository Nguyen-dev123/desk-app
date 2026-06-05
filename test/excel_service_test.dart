import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import 'package:excel_to_cmt_tool/services/excel_service.dart';

void main() {
  test('reads the bundled example xlsx file', () async {
    final bytes = File('example_data.xlsx').readAsBytesSync();

    final students = await ExcelService.readExcelBytes(bytes);

    expect(students, hasLength(4));
    expect(students.first.mssv, 'SV001');
    expect(students.first.hoTen, 'Nguyễn Văn A');
    expect(students.first.diem, 8.5);
  });
}
