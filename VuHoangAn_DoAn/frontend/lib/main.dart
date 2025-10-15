import 'package:flutter/material.dart';
import 'theme.dart';
import 'screens/nav_wrapper.dart';

// -----------Điểm bắt đầu của ứng dụng---------
void main() {
  runApp(const StudentManagementApp());
}

//----------- Widget gốc của ứng dụng--------------
class StudentManagementApp extends StatelessWidget {
  const StudentManagementApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Management Admin', // Tiêu đề ứng dụng
      debugShowCheckedModeBanner: false, // Ẩn banner debug
      theme: appTheme, // Theme mặc định của ứng dụng
      home: const NavWrapper(), // Trang chính khi mở app
    );
  }
}
