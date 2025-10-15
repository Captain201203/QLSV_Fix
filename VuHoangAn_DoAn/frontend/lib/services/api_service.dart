import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://localhost:3000';

  static Map<String, String> get headers => {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
  };

  static Future<dynamic> get(String endpoint) async{
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.get(url);
    return _handleResponse(response);
  } 

  static Future<dynamic> post(String endpoint, Map<String,dynamic> data) async{
    final url = Uri.parse('$baseUrl$endpoint'); // tạo Url, nối endpoint vào baseUrl, endpoint được khai báo trong service cụ thể
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data), //chuyển Map thành JSON string trước khi gửi

    );
    return _handleResponse( response);

  }

  static Future<dynamic> put(String endpoint, Map<String, dynamic> data) async{
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.put(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(data),
    );
    return _handleResponse(response);
  }

  static Future<dynamic> delete(String endpoint)async{
    final url = Uri.parse('$baseUrl$endpoint');
    final response = await http.delete(url);
    return _handleResponse(response);
  }


  //--------------------------------------------------------------
  


  static dynamic _handleResponse(http.Response response){
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }

  
  }
}