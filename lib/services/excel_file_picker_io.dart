import 'dart:convert';
import 'dart:io';

import 'package:path/path.dart' as path;

import 'picked_excel_file.dart';

Future<PickedExcelFile?> pickExcelFile() async {
  if (!Platform.isWindows) {
    throw UnsupportedError('Nen tang nay chua ho tro chon file Excel');
  }

  final selectedPath = await _pickExcelFileOnWindows();
  if (selectedPath == null || selectedPath.isEmpty) {
    return null;
  }

  final file = File(selectedPath);
  return PickedExcelFile(
    name: path.basename(selectedPath),
    path: selectedPath,
    bytes: await file.readAsBytes(),
  );
}

Future<String?> _pickExcelFileOnWindows() async {
  const script = r'''
Add-Type -AssemblyName System.Windows.Forms
$dialog = New-Object System.Windows.Forms.OpenFileDialog
$dialog.Filter = 'Excel Files (*.xlsx;*.xls)|*.xlsx;*.xls|All Files (*.*)|*.*'
$dialog.Multiselect = $false
$result = $dialog.ShowDialog()
if ($result -eq [System.Windows.Forms.DialogResult]::OK) {
  [Convert]::ToBase64String([System.Text.Encoding]::UTF8.GetBytes($dialog.FileName))
}
''';

  final result = await Process.run(
    'powershell.exe',
    const [
      '-NoProfile',
      '-Sta',
      '-ExecutionPolicy',
      'Bypass',
      '-Command',
      script,
    ],
  );

  if (result.exitCode != 0) {
    throw Exception((result.stderr as String).trim());
  }

  final encodedPath = (result.stdout as String).trim();
  if (encodedPath.isEmpty) {
    return null;
  }

  return utf8.decode(base64.decode(encodedPath));
}
