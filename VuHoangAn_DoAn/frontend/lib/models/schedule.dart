class Schedule {
  String id; // Mã lịch học
  String subject; //  môn học
  String day; // ví dụ: 'Thứ Hai' hoặc 'Monday'
  String time; // ví dụ: '08:00 - 10:00'
  String room; // Phòng học

  Schedule({
    required this.id,
    required this.subject,
    required this.day,
    required this.time,
    required this.room,
  });
}
