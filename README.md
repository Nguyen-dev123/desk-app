# 📊 Excel to CMT Tool

Tool đọc file Excel và xuất ra file `.cmt` để comment về đề tài đồ án sinh viên.

## ✨ Tính năng

- ✅ Đọc file Excel (.xlsx, .xls)
- ✅ Hiển thị danh sách sinh viên và đề tài
- ✅ Xuất file `.cmt` với format comment đẹp
- ✅ Tự động tạo nhận xét mẫu nếu chưa có
- ✅ Hỗ trợ Windows, macOS, Linux

## 📋 Cấu trúc file Excel yêu cầu

File Excel cần có các cột theo thứ tự:

| MSSV | Họ và tên | Tên đề tài | Mô tả | Điểm | Nhận xét |
|------|-----------|------------|-------|------|----------|
| SV001 | Nguyễn Văn A | Xây dựng ứng dụng quản lý | ... | 8.5 | Tốt |

**Lưu ý:** Dòng đầu tiên là header, dữ liệu bắt đầu từ dòng 2.

## 🚀 Cài đặt và chạy

### 1. Cài đặt Flutter

Tải Flutter tại: https://flutter.dev/docs/get-started/install

### 2. Kiểm tra Flutter

```bash
flutter --version
flutter doctor
```

### 3. Enable Flutter Desktop

**macOS:**
```bash
flutter config --enable-macos-desktop
```

**Windows:**
```bash
flutter config --enable-windows-desktop
```

**Linux:**
```bash
flutter config --enable-linux-desktop
```

### 4. Cài đặt dependencies

```bash
flutter pub get
```

### 5. Chạy ứng dụng

**macOS:**
```bash
flutter run -d macos
```

**Windows:**
```bash
flutter run -d windows
```

**Linux:**
```bash
flutter run -d linux
```

## 📦 Build app release

**macOS:**
```bash
flutter build macos --release
# File .app sẽ ở: build/macos/Build/Products/Release/
```

**Windows:**
```bash
flutter build windows --release
# File .exe sẽ ở: build\windows\runner\Release\
```

**Linux:**
```bash
flutter build linux --release
# File sẽ ở: build/linux/x64/release/bundle/
```

## 📖 Hướng dẫn sử dụng

1. **Mở app** - Khởi động Excel to CMT Tool
2. **Chọn file Excel** - Click "Chọn File Excel" và chọn file dữ liệu
3. **Xem preview** - Danh sách sinh viên sẽ hiển thị
4. **Xuất file .cmt** - Click "Xuất File .CMT" để tạo file comment
5. **Tìm file output** - File .cmt sẽ được lưu trong thư mục Downloads/Documents

## 📄 Format file .cmt

```
═══════════════════════════════════════════════════════
      NHẬN XÉT ĐỀ TÀI ĐỒ ÁN - FILE COMMENT
      Thời gian tạo: 2026-06-05 12:47:00.000
      Tổng số sinh viên: 30
═══════════════════════════════════════════════════════

─────────────────────────────────────────────────────
STT: 1
MSSV: SV001
Họ và tên: Nguyễn Văn A
─────────────────────────────────────────────────────

ĐỀ TÀI: Xây dựng ứng dụng quản lý sinh viên

MÔ TẢ:
Ứng dụng giúp quản lý thông tin sinh viên...

ĐIỂM: 8.5

NHẬN XÉT:
Đề tài có tính ứng dụng thực tế...

═══════════════════════════════════════════════════════
```

## 🛠️ Tech Stack

- **Framework:** Flutter (Dart)
- **Packages:**
  - `excel` - Đọc file Excel
  - `file_picker` - Chọn file
  - `path_provider` - Quản lý đường dẫn
  - `path` - Xử lý path

## 📝 File mẫu Excel

Bạn có thể tạo file Excel mẫu với cấu trúc:

```
A1: MSSV       | B1: Họ và tên        | C1: Tên đề tài    | D1: Mô tả | E1: Điểm | F1: Nhận xét
A2: SV001      | B2: Nguyễn Văn A     | C2: Đề tài 1      | D2: ...   | E2: 8.5  | F2: Tốt
A3: SV002      | B3: Trần Thị B       | C3: Đề tài 2      | D3: ...   | E3: 9.0  | F3: Xuất sắc
```

## 🐛 Troubleshooting

### Lỗi: "flutter: command not found"
```bash
# Thêm Flutter vào PATH
export PATH="$PATH:$HOME/flutter/bin"
```

### Lỗi: Desktop not enabled
```bash
flutter config --enable-macos-desktop  # hoặc windows/linux
```

### Lỗi đọc file Excel
- Đảm bảo file Excel không bị hỏng
- Kiểm tra cấu trúc cột đúng thứ tự
- Đảm bảo dòng 1 là header

## 📞 Hỗ trợ

Nếu gặp lỗi hoặc cần hỗ trợ, vui lòng tạo issue hoặc liên hệ.

## 📜 License

MIT License - Tự do sử dụng và chỉnh sửa.
