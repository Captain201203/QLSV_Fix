import 'package:flutter/material.dart';
import 'package:frontend/screens/admin/student/student_form.dart';
import 'package:frontend/screens/admin/student/student_import_screen.dart';
import '../../../models/student.dart';
import '../../../services/student_service.dart'; // ❌ Không cần thiết nữa
// import 'student_form.dart'; // ❌ Tạm thời không dùng
import 'student_detail.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

//---------------- Widget hiển thị danh sách sinh viên---------------
class StudentListPage extends StatefulWidget {
  const StudentListPage({super.key});

  @override
  State<StudentListPage> createState() => _StudentListPageState();
}

// --------------State của trang — chứa danh sách sinh viên và thao tác CRUD---------------
class _StudentListPageState extends State<StudentListPage> {
  @override
  void initState() {
    super.initState();
    fetchStudents();
    // _testConnection(); // Test kết nối API
  }
  // ❌ COMMENTED: Danh sách sinh viên mẫu (Mock Data trong RAM - đã tắt)
  // List<Student> students = [
  //   Student(
  //     id: '1',
  //     studentId: 'SV001',
  //     studentName: 'Nguyễn Văn A',
  //     dateOfBirth: DateTime(2000, 1, 15),
  //     phoneNumber: '0123456789',
  //     email: 'a@gmail.com',
  //   ),
  //   Student(
  //     id: '2',
  //     studentId: 'SV002',
  //     studentName: 'Trần Thị B',
  //     dateOfBirth: DateTime(2001, 5, 20),
  //     phoneNumber: '0987654321',
  //     email: 'b@gmail.com',
  //   ),
  // ];

  // ✅ TODO: Thay thế bằng dữ liệu từ API
  List<Student> students = []; // Danh sách rỗng - sẽ load từ API

  // ❌ COMMENTED: CRUD functions cho Mock Data (đã tắt)
  // void _addStudent(Student s) {
  //   setState(() => students.add(s));
  // }

  // void _editStudent(Student s, int idx) {
  //   setState(() => students[idx] = s);
  // }

  // void _deleteStudent(int idx) {
  //   setState(() => students.removeAt(idx));
  // }

  // ✅ TODO: Templates for future API calls (currently unused)
  // ignore: unused_element
  Future<void> _addStudent(Student s) async {
    // TODO: Call API to create student
    print('TODO: API Call - Create student: ${s.studentName}');
  }

  // ignore: unused_element
  Future<void> _editStudent(Student s, int idx) async {
    // TODO: Call API to update student
    print('TODO: API Call - Update student: ${s.studentName}');

//----------------------------------------------------------------------------
  
  }

  // ignore: unused_element
  Future<void> _deleteStudent(int idx) async {
    // TODO: Call API to delete student
    print('TODO: API Call - Delete student at index: $idx');
  }

  Future<void> fetchStudents() async{
    const String apiUrl = 'http://localhost:3000/students'; // URL API
    try{
      final response = await http.get(Uri.parse(apiUrl));
      if(response.statusCode == 200){
        final List<dynamic> data = jsonDecode(response.body);

        if(mounted) {
          setState((){
            students = data.map((item)=>Student.fromJson(item)).toList();
          });
        }
      }else {
        print('Lỗi server: ${response.statusCode}');
        if(mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Lỗi server: ${response.statusCode}')),
          );
        }
      }
    }catch(error){
      print('Lỗi kết nối API: $error');
      if(mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Lỗi kết nối API: $error')),
        );
      }
    }
  }
  //----------------------------------------------------------------------------



  // Giao diện hiển thị danh sách sinh viên
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách sinh viên'),
        actions:[
          // Nút Import Excel trong AppBar
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const StudentImportScreen()),
              );
            },
            icon: const Icon(Icons.upload_file),
            tooltip: 'Import từ Excel',
          ),
          // Nút reload danh sách
          IconButton(
            onPressed: fetchStudents,
            icon: const Icon(Icons.refresh),
            tooltip: 'Làm mới danh sách',
          ),
        ],
      ),
      
    
      body: students.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.school_outlined,
                    size: 80,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Chưa có dữ liệu sinh viên',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Hãy thêm sinh viên mới hoặc import từ Excel',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey,
                    ),
                  ),
                  SizedBox(height: 24),
                  // Nút Import Excel nổi bật
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const StudentImportScreen()),
                          );
                        },
                        icon: Icon(Icons.upload_file),
                        label: Text('Import từ Excel'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                      ),
                      SizedBox(width: 16),
                      ElevatedButton.icon(
                        onPressed: () async {
                          final result = await Navigator.push<bool?>(
                            context,
                            MaterialPageRoute(builder: (_) => const StudentFormPage()),
                          );
                          if (result == true) {
                            await fetchStudents();
                          }
                        },
                        icon: Icon(Icons.person_add),
                        label: Text('Thêm sinh viên'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.blue,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            )
          : Column(
              children: [
                // Header với các nút action
                Container(
                  margin: EdgeInsets.all(12),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.1),
                        spreadRadius: 1,
                        blurRadius: 4,
                        offset: Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Tổng số sinh viên: ${students.length}',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.grey[700],
                          ),
                        ),
                      ),
                      // Nút Import Excel
                      ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => const StudentImportScreen()),
                          );
                        },
                        icon: Icon(Icons.upload_file, size: 18),
                        label: Text('Import Excel'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          minimumSize: Size(0, 36),
                        ),
                      ),
                      SizedBox(width: 8),
                      // Nút Export (nếu cần)
                      OutlinedButton.icon(
                        onPressed: () {
                          // TODO: Implement export functionality
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Chức năng export đang phát triển')),
                          );
                        },
                        icon: Icon(Icons.download, size: 18),
                        label: Text('Export'),
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          minimumSize: Size(0, 36),
                        ),
                      ),
                    ],
                  ),
                ),
                // Danh sách sinh viên
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: fetchStudents,
                    child: ListView.separated(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: students.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
          final s = students[index];
          return Card(
            elevation: 2,
            child: ListTile(
              // Avatar hiển thị icon mặc định (không còn hỗ trợ ảnh)
              leading: CircleAvatar(
                radius: 26,
                backgroundColor: Theme.of(
                  context,
                ).primaryColor.withValues(alpha: 0.15),
                child: const Icon(Icons.person, color: Colors.blue),
              ),
              // Hiển thị tên và thông tin cơ bản
              title: Text(
                s.studentName,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              subtitle: Text('Mã SV: ${s.studentId}\nLớp: ${s.className}\n${s.email}', maxLines: 3),
              isThreeLine: true,

              // Khi bấm vào, mở trang chi tiết sinh viên
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StudentDetailPage(student: s),
                  ),
                );
              },

              // Các nút chỉnh sửa và xóa
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Nút sửa
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.blue),
                    onPressed: () async {
                      // ✅ Consistent với ADD logic - Form tự update, List chỉ reload
                      final result = await Navigator.push<bool?>(
                        context,
                        MaterialPageRoute(builder: (_) => StudentFormPage(student: s)),
                      );

                      // Nếu form update thành công (return true), reload danh sách
                      if (result == true) {
                        await fetchStudents(); // Reload toàn bộ dữ liệu từ API
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Danh sách đã được cập nhật')),
                        );
                      }
                    },
                  ),
                  //-----------------------------------------------------------
                  // Nút xóa
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () async {
                      // Hiển thị dialog xác nhận
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (context) => AlertDialog(
                          title: const Text('Xác nhận xóa'),
                          content: Text('Bạn có chắc muốn xóa sinh viên "${s.studentName}" không?'),
                          actions: [
                            


                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('Hủy'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('Xóa', style: TextStyle(color: Colors.red)),
                            ),
                          ],
                        ),
                      );

                      // Nếu user xác nhận xóa
                      if (confirm == true) {
                        try {
                          // Gọi API xóa
                          await StudentService.deleteStudent(s.id);
                          // Reload danh sách từ API
                          await fetchStudents();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Xóa sinh viên thành công')),
                          );
                        } catch (e) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Xóa sinh viên thất bại: $e')),
                          );
                        }
                      }
                    },
                  ),
                ],
              ),
            ),
          );
        },
                    ),
                  ),
                ),
              ],
            ),

      // Nút nổi thêm sinh viên mới
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push<bool?>( // chờ kết quả từ form
            context,
            MaterialPageRoute(builder: (_) => const StudentFormPage()) // Mở form thêm sinh viên
          );

          // ✅ Nếu form thành công (return true), reload danh sách
          if (result == true) {
            await fetchStudents(); // Reload toàn bộ dữ liệu từ API
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Danh sách đã được cập nhật')),
            );
          }
        },
        backgroundColor: Theme.of(context).primaryColor,
        child: const Icon(Icons.add),
      ),
    );
  }
}
