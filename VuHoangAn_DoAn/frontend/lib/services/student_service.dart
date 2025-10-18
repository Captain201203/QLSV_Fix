import '../models/student.dart';
import 'api_service.dart';

class StudentService {
  static const String _endpoint = "/students";


// Lấy danh sách sinh viên
  static Future <List<Student>> getStudents() async{
    final data = await ApiService.get(_endpoint);
    return (data as List).map((item) => Student.fromJson(item)).toList(); 
    // data as List: ép kiểu data thành List
    // .map((item) => Student.fromJson(item)): chuyển từng item trong List thành Student
    // .toList(): chuyển kết quả map thành List<Student>
  }


// tạo sinh viên mới
  static Future<Student> createStudent(Student student) async{
    
    final data = await ApiService.post(_endpoint, student.toJson()); // Gọi API POST với dữ liệu JSON
    return Student.fromJson(data);
  }


// sửa thông tin sinh viên
  static Future<Student> updateStudent(String id, Map<String,dynamic> updateData) async{ //updateData là Map chứa các trường cần cập nhật
    final data = await ApiService.put("$_endpoint/$id", updateData); 
    return Student.fromJson(data);
    // $_endpoint/$id: endpoint với id sinh viên để cập nhật đúng đối tượng

  }


// Xóa sinh viên
  static Future<void> deleteStudent(String id) async{
    await ApiService.delete("$_endpoint/$id");
  }

  //Sinh viên đăng nhập
  static Future<Student?> loginStudent(String email, String studentId) async {
    try {
      final data = await ApiService.get('/students/login?email=$email&studentId=$studentId');
      return Student.fromJson(data);
    } catch (e) {
      throw Exception('Lỗi đăng nhập: $e');
    }
  }
}