import 'dart:io';

import 'package:excel/excel.dart';

void main() {
  final excel = Excel.createExcel();
  const sheetName = 'Sheet1';
  excel.rename('Sheet1', sheetName);

  final rows = <List<CellValue?>>[
    [
      TextCellValue('MSSV'),
      TextCellValue('Họ và tên'),
      TextCellValue('Tên đề tài'),
      TextCellValue('Mô tả'),
      TextCellValue('Điểm'),
      TextCellValue('Nhận xét'),
    ],
    [
      TextCellValue('SV001'),
      TextCellValue('Nguyễn Văn A'),
      TextCellValue('Xây dựng ứng dụng quản lý sinh viên'),
      TextCellValue('Ứng dụng giúp quản lý thông tin sinh viên, điểm, học phí'),
      const DoubleCellValue(8.5),
      TextCellValue('Đề tài tốt, có tính ứng dụng cao'),
    ],
    [
      TextCellValue('SV002'),
      TextCellValue('Trần Thị B'),
      TextCellValue('Hệ thống thương mại điện tử'),
      TextCellValue('Website bán hàng trực tuyến với tích hợp thanh toán'),
      const DoubleCellValue(9.0),
      TextCellValue('Xuất sắc, đầy đủ tính năng'),
    ],
    [
      TextCellValue('SV003'),
      TextCellValue('Lê Văn C'),
      TextCellValue('Ứng dụng chat realtime'),
      TextCellValue('Chat app với WebSocket và Firebase'),
      const DoubleCellValue(7.5),
      TextCellValue('Cần cải thiện giao diện'),
    ],
    [
      TextCellValue('SV004'),
      TextCellValue('Phạm Thị D'),
      TextCellValue('Tool đọc file Excel xuất CMT'),
      TextCellValue('Tool hỗ trợ giáo viên comment đề tài'),
      const DoubleCellValue(8.0),
      TextCellValue('Ý tưởng hay, thực hiện tốt'),
    ],
  ];

  for (final row in rows) {
    excel.appendRow(sheetName, row);
  }

  final bytes = excel.save(fileName: 'example_data.xlsx');
  if (bytes == null) {
    throw StateError('Không tạo được file example_data.xlsx');
  }

  File('example_data.xlsx').writeAsBytesSync(bytes, flush: true);
}
