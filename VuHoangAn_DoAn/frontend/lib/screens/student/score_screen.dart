import 'package:flutter/material.dart';

class ScoreScreen extends StatelessWidget {
  const ScoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Điểm'),
        backgroundColor: Colors.blueAccent,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Thanh chọn học kỳ
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Học kỳ 3 năm học 2024 - 2025',
                  style: TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 16),
                ),
                IconButton(
                  icon: const Icon(Icons.refresh, color: Colors.blueAccent),
                  onPressed: () {},
                )
              ],
            ),
            const SizedBox(height: 8),

            // Bảng điểm
            Table(
              border: TableBorder.all(color: Colors.grey.shade300),
              columnWidths: const {
                0: FlexColumnWidth(2),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
                5: FlexColumnWidth(1),
                6: FlexColumnWidth(1),
              },
              children: [
                const TableRow(
                  decoration: BoxDecoration(color: Color(0xFFE3F2FD)),
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Môn học', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('TC', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('KT1', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('KT2', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Điểm thi', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Hệ 4', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Chữ', style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
                const TableRow(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('Pháp luật đại cương'),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('3'),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('-'),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('7.0'),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('7.5'),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('3.0'),
                    ),
                    Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text('B'),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Text('Điểm trung bình học kỳ (hệ 4):  3.00',
                style: TextStyle(fontSize: 15)),
            const Text('Điểm trung bình tích lũy (hệ 4):  3.00',
                style: TextStyle(fontSize: 15)),
            const Text('Số tín chỉ đạt:  3', style: TextStyle(fontSize: 15)),
            const Text('Số tín chỉ tích lũy:  122',
                style: TextStyle(fontSize: 15)),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {},
              child: const Text(
                'Xem tất cả học kỳ >>',
                style: TextStyle(
                    color: Colors.blue,
                    fontSize: 15,
                    fontWeight: FontWeight.w500),
              ),
            )
          ],
        ),
      ),
    );
  }
}
