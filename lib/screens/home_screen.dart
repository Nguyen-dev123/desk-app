import 'package:flutter/material.dart';
import '../models/student_project.dart';
import '../services/excel_service.dart';
import '../services/cmt_service.dart';
import '../services/excel_file_picker.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<StudentProject> _students = [];
  bool _isLoading = false;
  String? _selectedFilePath;
  String? _outputFilePath;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Excel to CMT Tool - Comment Đề Tài Đồ Án'),
        centerTitle: true,
        elevation: 2,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Card hướng dẫn
            _buildInstructionCard(),
            const SizedBox(height: 24),

            // Nút chọn file Excel
            ElevatedButton.icon(
              onPressed: _isLoading ? null : _pickExcelFile,
              icon: const Icon(Icons.file_upload, size: 24),
              label:
                  const Text('Chọn File Excel', style: TextStyle(fontSize: 16)),
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16),
                backgroundColor: Colors.blue,
                foregroundColor: Colors.white,
              ),
            ),

            if (_selectedFilePath != null) ...[
              const SizedBox(height: 16),
              _buildSelectedFileInfo(),
            ],

            const SizedBox(height: 24),

            // Danh sách sinh viên
            Expanded(
              child: _buildStudentList(),
            ),

            const SizedBox(height: 16),

            // Nút xuất file .cmt
            if (_students.isNotEmpty)
              ElevatedButton.icon(
                onPressed: _isLoading ? null : _exportToCmt,
                icon: const Icon(Icons.file_download, size: 24),
                label: const Text('Xuất File .CMT',
                    style: TextStyle(fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),

            if (_outputFilePath != null) ...[
              const SizedBox(height: 16),
              _buildOutputFileInfo(),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildInstructionCard() {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.info_outline, color: Colors.blue[700]),
                const SizedBox(width: 8),
                Text(
                  'Hướng dẫn sử dụng',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue[700],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Text('1. Chuẩn bị file Excel với các cột:'),
            const Text(
                '   • MSSV | Họ tên | Tên đề tài | Mô tả | Điểm | Nhận xét'),
            const SizedBox(height: 8),
            const Text('2. Nhấn "Chọn File Excel" để import dữ liệu'),
            const SizedBox(height: 8),
            const Text('3. Xem preview danh sách sinh viên'),
            const SizedBox(height: 8),
            const Text('4. Nhấn "Xuất File .CMT" để tạo file comment'),
          ],
        ),
      ),
    );
  }

  Widget _buildSelectedFileInfo() {
    final fileName = _fileNameFromPath(_selectedFilePath!);
    return Card(
      color: Colors.blue[50],
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('File đã chọn:',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                  Text(fileName, style: const TextStyle(fontSize: 12)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOutputFileInfo() {
    final fileName = _fileNameFromPath(_outputFilePath!);
    return Card(
      color: Colors.green[50],
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.green),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('✅ Xuất file thành công!',
                      style: TextStyle(
                          fontWeight: FontWeight.bold, color: Colors.green)),
                  const SizedBox(height: 4),
                  Text(fileName, style: const TextStyle(fontSize: 12)),
                  const SizedBox(height: 4),
                  Text('Đường dẫn: $_outputFilePath',
                      style: const TextStyle(fontSize: 10, color: Colors.grey)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStudentList() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (_students.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'Chưa có dữ liệu',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
            const SizedBox(height: 8),
            Text(
              'Vui lòng chọn file Excel để bắt đầu',
              style: TextStyle(fontSize: 14, color: Colors.grey[500]),
            ),
          ],
        ),
      );
    }

    return Card(
      elevation: 2,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Danh sách sinh viên (${_students.length})',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.separated(
              itemCount: _students.length,
              separatorBuilder: (context, index) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final student = _students[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.blue[100],
                    child: Text('${index + 1}'),
                  ),
                  title: Text(
                    student.hoTen,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('MSSV: ${student.mssv}'),
                      Text(
                        'Đề tài: ${student.tenDeTai}',
                        style: const TextStyle(color: Colors.blue),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  trailing: student.diem != null
                      ? Chip(
                          label: Text('${student.diem}'),
                          backgroundColor: Colors.green[100],
                        )
                      : null,
                  isThreeLine: true,
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _pickExcelFile() async {
    try {
      final selectedFile = await pickExcelFile();

      if (selectedFile != null) {
        setState(() {
          _isLoading = true;
          _selectedFilePath = selectedFile.path ?? selectedFile.name;
          _outputFilePath = null; // Reset output file path
        });

        final students = await ExcelService.readExcelBytes(selectedFile.bytes);

        setState(() {
          _students = students;
          _isLoading = false;
        });

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('✅ Đọc thành công ${students.length} sinh viên'),
              backgroundColor: Colors.green,
            ),
          );
        }
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Lỗi: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _exportToCmt() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final outputPath = await CmtService.exportToCmtFile(_students);

      setState(() {
        _isLoading = false;
        _outputFilePath = outputPath;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Xuất file .cmt thành công!'),
            backgroundColor: Colors.green,
            duration: Duration(seconds: 3),
          ),
        );
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Lỗi xuất file: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  String _fileNameFromPath(String filePath) {
    return filePath.split(RegExp(r'[\\/]')).last;
  }
}
