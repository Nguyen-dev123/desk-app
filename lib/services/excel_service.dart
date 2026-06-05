import 'dart:typed_data';
import 'package:excel/excel.dart';
import '../models/student_project.dart';

class ExcelService {
  /// Đọc bytes Excel và parse thành danh sách StudentProject.
  static Future<List<StudentProject>> readExcelBytes(Uint8List bytes) async {
    try {
      final excel = Excel.decodeBytes(bytes);
      
      List<StudentProject> students = [];
      
      // Lấy sheet đầu tiên
      final sheet = excel.tables.keys.first;
      final table = excel.tables[sheet];
      
      if (table == null) {
        throw Exception('Không tìm thấy dữ liệu trong file Excel');
      }
      
      // Bỏ qua dòng header (dòng đầu tiên)
      for (int i = 1; i < table.rows.length; i++) {
        final row = table.rows[i];
        
        // Kiểm tra nếu dòng rỗng
        if (row.isEmpty || _isEmptyRow(row)) continue;
        
        try {
          final student = StudentProject(
            mssv: _getCellValue(row, 0),
            hoTen: _getCellValue(row, 1),
            tenDeTai: _getCellValue(row, 2),
            moTa: _getCellValue(row, 3),
            diem: _parseDouble(_getCellValue(row, 4)),
            nhanXet: _getCellValue(row, 5),
          );
          
          students.add(student);
        } catch (e) {
          continue;
        }
      }
      
      return students;
    } catch (e) {
      throw Exception('Lỗi đọc file Excel: $e');
    }
  }
  
  /// Lấy giá trị từ cell
  static String _getCellValue(List<Data?> row, int index) {
    if (index >= row.length || row[index] == null) {
      return '';
    }
    return row[index]?.value?.toString() ?? '';
  }
  
  /// Parse string thành double
  static double? _parseDouble(String value) {
    if (value.isEmpty) return null;
    try {
      return double.parse(value);
    } catch (e) {
      return null;
    }
  }
  
  /// Kiểm tra dòng có rỗng không
  static bool _isEmptyRow(List<Data?> row) {
    return row.every((cell) => cell == null || cell.value == null || cell.value.toString().trim().isEmpty);
  }
}
