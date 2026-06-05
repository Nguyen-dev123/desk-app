# Excel to CMT Tool

Windows desktop app built with Flutter. The app reads an Excel file and exports
a `.cmt` comment file.

## Requirements

- Flutter SDK
- Visual Studio Build Tools 2022 with the "Desktop development with C++" workload

## Run On Windows

```powershell
flutter pub get
flutter run -d windows
```

## Build EXE

```powershell
flutter build windows --release
```

Release output:

```text
build\windows\x64\runner\Release\excel_to_cmt_tool.exe
```

## Excel Format

The first row is the header. Data starts on row 2.

```text
MSSV | Ho ten | Ten de tai | Mo ta | Diem | Nhan xet
```
