import 'package:flutter/material.dart';
import '../../../models/schedule.dart';
import 'schedule_form.dart';

// -----------------Widget chính hiển thị danh sách thời khóa biểu---------------
class ScheduleListPage extends StatefulWidget {
  const ScheduleListPage({super.key});

  @override
  State<ScheduleListPage> createState() => _ScheduleListPageState();
}

// ------------State của trang — chứa danh sách lịch học và các thao tác CRUD----------------
class _ScheduleListPageState extends State<ScheduleListPage> {
  // Danh sách thời khóa biểu mẫu ban đầu
  List<Schedule> schedules = [
    Schedule(
      id: '1',
      subject: 'Toán',
      day: 'Thứ Hai',
      time: '08:00 - 10:00',
      room: 'A101',
    ),
    Schedule(
      id: '2',
      subject: 'Lập trình',
      day: 'Thứ Ba',
      time: '10:00 - 12:00',
      room: 'B202',
    ),
  ];

  // Thêm lịch học mới vào danh sách
  void _add(Schedule s) => setState(() => schedules.add(s));

  // Sửa thông tin lịch học có sẵn
  void _edit(Schedule s) {
    final idx = schedules.indexWhere((e) => e.id == s.id);
    if (idx != -1) setState(() => schedules[idx] = s);
  }

  // Xóa lịch học theo id
  void _delete(String id) =>
      setState(() => schedules.removeWhere((e) => e.id == id));

  // Mở form thêm/sửa lịch học
  Future<void> _open({Schedule? schedule}) async {
    final res = await Navigator.push<Schedule?>(
      context,
      MaterialPageRoute(builder: (_) => ScheduleFormPage(schedule: schedule)),
    );
    if (res != null) {
      if (schedule == null) {
        _add(res); // Thêm mới nếu schedule là null
      } else {
        _edit(res); // Cập nhật nếu đang sửa
      }
    }
  }

  // --------------Giao diện hiển thị danh sách lịch học--------------
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thời khóa biểu')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: schedules.length,
        itemBuilder: (context, i) {
          final s = schedules[i];
          return Card(
            child: ListTile(
              // Avatar biểu tượng môn học
              leading: CircleAvatar(
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withValues(alpha: 0.12),
                child: const Icon(Icons.book, color: Colors.blue),
              ),
              // Hiển thị tên môn học
              title: Text(
                s.subject,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              // Hiển thị ngày, giờ và phòng học
              subtitle: Text('${s.day} • ${s.time}\nPhòng: ${s.room}'),
              isThreeLine: true,
              // Các nút chỉnh sửa và xóa
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Nút sửa
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () => _open(schedule: s),
                  ),
                  // Nút xóa
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _delete(s.id),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      // Nút nổi để thêm lịch học mới
      floatingActionButton: FloatingActionButton(
        backgroundColor: Theme.of(context).primaryColor,
        onPressed: () => _open(),
        child: const Icon(Icons.add),
      ),
    );
  }
}
