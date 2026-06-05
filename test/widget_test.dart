import 'package:flutter_test/flutter_test.dart';

import 'package:excel_to_cmt_tool/main.dart';

void main() {
  testWidgets('shows the Excel to CMT home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(
      find.text('Excel to CMT Tool - Comment Đề Tài Đồ Án'),
      findsOneWidget,
    );
    expect(find.text('Chọn File Excel'), findsOneWidget);
    expect(find.text('Chưa có dữ liệu'), findsOneWidget);
  });
}
