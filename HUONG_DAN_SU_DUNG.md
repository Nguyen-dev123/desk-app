# 📚 HƯỚNG DẪN SỬ DỤNG CHI TIẾT

## 🎯 Mục đích

Tool này giúp **giảng viên/giáo viên** tự động hóa việc tạo file comment cho đề tài đồ án của sinh viên.

## 📋 Quy trình sử dụng

### Bước 1: Chuẩn bị dữ liệu Excel

1. Mở Microsoft Excel, Google Sheets, hoặc LibreOffice Calc
2. Tạo file mới với cấu trúc sau:

| Cột | Tên cột | Bắt buộc | Mô tả |
|-----|---------|----------|-------|
| A | MSSV | ✅ Có | Mã số sinh viên |
| B | Họ và tên | ✅ Có | Họ tên đầy đủ |
| C | Tên đề tài | ✅ Có | Tên đề tài đồ án |
| D | Mô tả | ✅ Có | Mô tả chi tiết đề tài |
| E | Điểm | ❌ Không | Điểm số (nếu có) |
| F | Nhận xét | ❌ Không | Nhận xét của GV |

3. **Lưu ý quan trọng:**
   - Dòng 1 PHẢI là header (tên cột)
   - Dữ liệu bắt đầu từ dòng 2
   - Không để dòng trống giữa các sinh viên
   - Lưu file định dạng `.xlsx` hoặc `.xls`

### Bước 2: Chạy ứng dụng

#### Trên macOS:
```bash
cd /đường/dẫn/tới/project
flutter run -d macos
```

#### Trên Windows:
```bash
cd C:\duong\dan\toi\project
flutter run -d windows
```

#### Trên Linux:
```bash
cd /đường/dẫn/tới/project
flutter run -d linux
```

### Bước 3: Import file Excel

1. Nhấn nút **"Chọn File Excel"** (màu xanh dương)
2. Chọn file Excel đã chuẩn bị ở Bước 1
3. Đợi app đọc và hiển thị danh sách sinh viên

### Bước 4: Kiểm tra preview

- Xem danh sách sinh viên đã được load
- Kiểm tra thông tin: MSSV, Họ tên, Đề tài
- Nếu có điểm, sẽ hiển thị chip màu xanh lá

### Bước 5: Xuất file .cmt

1. Nhấn nút **"Xuất File .CMT"** (màu xanh lá)
2. Đợi vài giây để app tạo file
3. Thông báo thành công sẽ hiện ra

### Bước 6: Tìm file output

File `.cmt` sẽ được lưu tại:

**macOS/Linux:**
```
~/Downloads/comments_[timestamp].cmt
```

**Windows:**
```
C:\Users\[YourName]\Documents\comments_[timestamp].cmt
```

## 📄 Cấu trúc file .cmt output

File `.cmt` là file text thuần, có thể mở bằng:
- Notepad (Windows)
- TextEdit (macOS)
- Sublime Text, VS Code, Notepad++

Nội dung file gồm:

```
═══════════════════════════════════════════════════════
      NHẬN XÉT ĐỀ TÀI ĐỒ ÁN - FILE COMMENT
      Thời gian tạo: [Timestamp]
      Tổng số sinh viên: [Số lượng]
═══════════════════════════════════════════════════════

[Thông tin từng sinh viên]

STT: 1
MSSV: SV001
Họ và tên: Nguyễn Văn A
─────────────────────────────────────────────────────

ĐỀ TÀI: [Tên đề tài]

MÔ TẢ:
[Mô tả chi tiết]

ĐIỂM: [Điểm số nếu có]

NHẬN XÉT:
[Nhận xét của GV hoặc auto-generate]

═══════════════════════════════════════════════════════
```

## 🎨 Tùy chỉnh nhận xét

### Nhận xét có sẵn trong Excel

Nếu cột "Nhận xét" (cột F) có dữ liệu, tool sẽ dùng nhận xét đó.

### Nhận xét tự động

Nếu cột "Nhận xét" trống, tool sẽ tự động tạo nhận xét mẫu:

```
Đề tài: "[Tên đề tài]"

Điểm mạnh:
- Đề tài có tính ứng dụng thực tế
- Nội dung phù hợp với chuyên ngành

Điểm cần cải thiện:
- Cần bổ sung thêm chi tiết về phương pháp thực hiện
- Nên làm rõ hơn về mục tiêu và kết quả mong đợi

Kết luận: Đề tài đạt yêu cầu và được phê duyệt.
```

## 💡 Tips & Tricks

### 1. Import nhiều lần

- Bạn có thể import file Excel mới bất cứ lúc nào
- Dữ liệu cũ sẽ được thay thế bằng dữ liệu mới

### 2. Xuất nhiều lần

- Mỗi lần xuất sẽ tạo file mới với timestamp khác nhau
- Không ghi đè lên file cũ

### 3. Định dạng file Excel

- Hỗ trợ cả `.xlsx` (Excel 2007+) và `.xls` (Excel cũ)
- Nên dùng `.xlsx` cho tốc độ xử lý nhanh hơn

### 4. Xử lý lỗi

**Lỗi: "Không đọc được file Excel"**
- Kiểm tra file có bị hỏng không
- Đảm bảo file không đang mở trong Excel

**Lỗi: "Cột không đúng"**
- Kiểm tra thứ tự cột: MSSV | Họ tên | Tên đề tài | Mô tả | Điểm | Nhận xét
- Đảm bảo dòng 1 là header

**App không khởi động được**
- Chạy `flutter doctor` để kiểm tra
- Chạy `flutter pub get` để cài dependencies

## 🔧 Nâng cao

### Chỉnh sửa template nhận xét

Mở file `lib/services/cmt_service.dart` và tìm hàm `_generateDefaultComment()`:

```dart
static String _generateDefaultComment(StudentProject student) {
  final buffer = StringBuffer();
  
  // Tùy chỉnh nội dung nhận xét tại đây
  buffer.writeln('Đề tài: "${student.tenDeTai}"');
  buffer.writeln();
  buffer.writeln('Điểm mạnh:');
  buffer.writeln('- [Tùy chỉnh...]');
  // ...
  
  return buffer.toString();
}
```

### Thay đổi format file output

Mở file `lib/services/cmt_service.dart` và chỉnh sửa hàm `exportToCmtFile()`.

## 📞 Hỗ trợ

Nếu gặp vấn đề:

1. Đọc kỹ thông báo lỗi trên app
2. Kiểm tra file Excel theo đúng format
3. Xem log trong terminal khi chạy `flutter run`
4. Liên hệ developer để được hỗ trợ

## 🎓 Example Use Case

**Scenario:** Thầy Nguyễn có 50 sinh viên nộp đề tài đồ án

1. Thầy tạo file Excel với 50 dòng dữ liệu
2. Import vào tool → Xem preview 50 sinh viên
3. Xuất file .cmt → Có file comment cho cả 50 sinh viên
4. Mở file .cmt → Copy paste nhận xét cho từng sinh viên
5. Hoặc in ra giấy để lưu trữ

**Tiết kiệm thời gian:** 5 phút thay vì 2 giờ gõ tay! ⚡
