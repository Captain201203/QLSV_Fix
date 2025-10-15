import 'package:flutter/material.dart';
import '../../../models/schedule.dart';

// ---------------Widget chính của trang — form thêm hoặc sửa thời khóa biểu--------------
class ScheduleFormPage extends StatefulWidget {
  final Schedule? schedule; // Dữ liệu thời khóa biểu (nếu đang sửa)
  const ScheduleFormPage({super.key, this.schedule});

  @override
  State<ScheduleFormPage> createState() => _ScheduleFormPageState();
}

//---------------- State của trang — xử lý nhập dữ liệu và lưu lịch học----------------
class _ScheduleFormPageState extends State<ScheduleFormPage> {
  // Khóa form để xác thực dữ liệu
  final _formKey = GlobalKey<FormState>();

  // Các controller điều khiển giá trị nhập vào
  late TextEditingController _subjectCtrl, _dayCtrl, _timeCtrl, _roomCtrl;

  // Khởi tạo controller, gán dữ liệu sẵn nếu đang ở chế độ sửa
  @override
  void initState() {
    super.initState();
    _subjectCtrl = TextEditingController(text: widget.schedule?.subject ?? '');
    _dayCtrl = TextEditingController(text: widget.schedule?.day ?? '');
    _timeCtrl = TextEditingController(text: widget.schedule?.time ?? '');
    _roomCtrl = TextEditingController(text: widget.schedule?.room ?? '');
  }

  // Giải phóng bộ nhớ khi widget bị hủy
  @override
  void dispose() {
    _subjectCtrl.dispose();
    _dayCtrl.dispose();
    _timeCtrl.dispose();
    _roomCtrl.dispose();
    super.dispose();
  }

  // Hàm lưu dữ liệu khi người dùng nhấn nút Lưu / Thêm
  void _save() {
    if (_formKey.currentState!.validate()) {
      // Tạo đối tượng Schedule mới từ dữ liệu nhập vào
      final s = Schedule(
        id:
            widget.schedule?.id ??
            DateTime.now().millisecondsSinceEpoch.toString(),
        subject: _subjectCtrl.text.trim(),
        day: _dayCtrl.text.trim(),
        time: _timeCtrl.text.trim(),
        room: _roomCtrl.text.trim(),
      );

      // Quay lại màn hình trước và gửi dữ liệu vừa nhập
      Navigator.pop(context, s);
    }
  }

  // ------------------Giao diện hiển thị form nhập thời khóa biểu-----------------
  @override
  Widget build(BuildContext context) {
    final isEdit = widget.schedule != null; // Kiểm tra đang sửa hay thêm mới

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? 'Sửa thời khóa biểu' : 'Thêm thời khóa biểu'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              // Ô nhập tên môn học
              TextFormField(
                controller: _subjectCtrl,
                decoration: const InputDecoration(labelText: 'Môn học'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Nhập môn' : null,
              ),
              const SizedBox(height: 12),

              // Ô nhập thứ hoặc ngày học
              TextFormField(
                controller: _dayCtrl,
                decoration: const InputDecoration(labelText: 'Thứ / Ngày'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Nhập ngày' : null,
              ),
              const SizedBox(height: 12),

              // Ô nhập thời gian học
              TextFormField(
                controller: _timeCtrl,
                decoration: const InputDecoration(labelText: 'Thời gian'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Nhập thời gian' : null,
              ),
              const SizedBox(height: 12),

              // Ô nhập phòng học
              TextFormField(
                controller: _roomCtrl,
                decoration: const InputDecoration(labelText: 'Phòng'),
                validator: (v) =>
                    v == null || v.trim().isEmpty ? 'Nhập phòng' : null,
              ),
              const SizedBox(height: 20),

              // Nút lưu hoặc thêm lịch học
              ElevatedButton(
                onPressed: _save,
                child: Text(isEdit ? 'Lưu' : 'Thêm'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
