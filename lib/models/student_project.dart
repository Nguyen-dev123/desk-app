class StudentProject {
  final String mssv;
  final String hoTen;
  final String tenDeTai;
  final String moTa;
  final double? diem;
  final String? nhanXet;

  StudentProject({
    required this.mssv,
    required this.hoTen,
    required this.tenDeTai,
    required this.moTa,
    this.diem,
    this.nhanXet,
  });

  Map<String, dynamic> toJson() => {
        'mssv': mssv,
        'hoTen': hoTen,
        'tenDeTai': tenDeTai,
        'moTa': moTa,
        'diem': diem,
        'nhanXet': nhanXet,
      };

  @override
  String toString() {
    return 'MSSV: $mssv | Họ tên: $hoTen | Đề tài: $tenDeTai';
  }
}
