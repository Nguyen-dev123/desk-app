import '../models/student_project.dart';
import 'cmt_saver_stub.dart'
    if (dart.library.io) 'cmt_saver_io.dart'
    if (dart.library.html) 'cmt_saver_web.dart' as cmt_saver;

class CmtService {
  /// Xuất danh sách sinh viên ra file .cmt
  static Future<String> exportToCmtFile(List<StudentProject> students) async {
    try {
      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final fileName = 'comments_$timestamp.cmt';
      final content = _buildCmtContent(students);

      return cmt_saver.saveCmtFile(fileName, content);
    } catch (e) {
      throw Exception('Lỗi xuất file .cmt: $e');
    }
  }

  static String _buildCmtContent(List<StudentProject> students) {
    final buffer = StringBuffer();

      // Header
      buffer.writeln('═══════════════════════════════════════════════════════');
      buffer.writeln('      NHẬN XÉT ĐỀ TÀI ĐỒ ÁN - FILE COMMENT');
      buffer.writeln('      Thời gian tạo: ${DateTime.now()}');
      buffer.writeln('      Tổng số sinh viên: ${students.length}');
      buffer.writeln('═══════════════════════════════════════════════════════');
      buffer.writeln();
      
      // Duyệt qua từng sinh viên
      for (int i = 0; i < students.length; i++) {
        final student = students[i];
        
        buffer.writeln('─────────────────────────────────────────────────────');
        buffer.writeln('STT: ${i + 1}');
        buffer.writeln('MSSV: ${student.mssv}');
        buffer.writeln('Họ và tên: ${student.hoTen}');
        buffer.writeln('─────────────────────────────────────────────────────');
        buffer.writeln();
        buffer.writeln('ĐỀ TÀI: ${student.tenDeTai}');
        buffer.writeln();
        buffer.writeln('MÔ TẢ:');
        buffer.writeln(student.moTa.isNotEmpty ? student.moTa : '(Chưa có mô tả)');
        buffer.writeln();
        
        if (student.diem != null) {
          buffer.writeln('ĐIỂM: ${student.diem}');
          buffer.writeln();
        }
        
        buffer.writeln('NHẬN XÉT:');
        if (student.nhanXet != null && student.nhanXet!.isNotEmpty) {
          buffer.writeln(student.nhanXet);
        } else {
          // Tự động tạo nhận xét mẫu
          buffer.writeln(_generateDefaultComment(student));
        }
        buffer.writeln();
        buffer.writeln('═══════════════════════════════════════════════════════');
        buffer.writeln();
      }
      
      // Footer
      buffer.writeln('─────────────────────────────────────────────────────');
      buffer.writeln('KẾT THÚC FILE COMMENT');
      buffer.writeln('─────────────────────────────────────────────────────');

    return buffer.toString();
  }
  
  /// Tạo nhận xét mẫu nếu chưa có
  static String _generateDefaultComment(StudentProject student) {
    final buffer = StringBuffer();
    
    buffer.writeln('Đề tài: "${student.tenDeTai}"');
    buffer.writeln();
    buffer.writeln('Điểm mạnh:');
    buffer.writeln('- Đề tài có tính ứng dụng thực tế');
    buffer.writeln('- Nội dung phù hợp với chuyên ngành');
    buffer.writeln();
    buffer.writeln('Điểm cần cải thiện:');
    buffer.writeln('- Cần bổ sung thêm chi tiết về phương pháp thực hiện');
    buffer.writeln('- Nên làm rõ hơn về mục tiêu và kết quả mong đợi');
    buffer.writeln();
    buffer.writeln('Kết luận: Đề tài đạt yêu cầu và được phê duyệt.');
    
    return buffer.toString();
  }
}
