import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/student.dart';
import 'api_service.dart';
class StudentService {
  static const String _endpoint = "/students";

  static Future <List<Student>> getStudents() async{
    final data = await ApiService.get(_endpoint);
    return (data as List).map((item) => Student.fromJson(item)).toList(); 
    // data as List: ép kiểu data thành List
    // .map((item) => Student.fromJson(item)): chuyển từng item trong List thành Student
    // .toList(): chuyển kết quả map thành List<Student>
  }

  static Future<Student> createStudent(Student student) async{
    
    final data = await ApiService.post(_endpoint, student.toJson()); // Gọi API POST với dữ liệu JSON
    return Student.fromJson(data);
  }

  static Future<Student> updateStudent(String id, Map<String,dynamic> updateData) async{ //updateData là Map chứa các trường cần cập nhật
    final data = await ApiService.put("$_endpoint/$id", updateData); 
    return Student.fromJson(data);
    // $_endpoint/$id: endpoint với id sinh viên để cập nhật đúng đối tượng

  }

  static Future<void> deleteStudent(String id) async{
    await ApiService.delete("$_endpoint/$id");
  }

}