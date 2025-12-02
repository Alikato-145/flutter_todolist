import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
class ApiService {
  final String baseUrl = dotenv.env['API_URL'] ?? 'http://default-url.com';
  Future<bool> createTodo(String topic,String detail)async{
    final url = Uri.parse("$baseUrl/todos");
    final response = await http.post(url,
      headers: {"Content-Type":"application/json"},
      body: jsonEncode({
        "topic":topic,
        "detail":detail,
      }),
    );
    return response.statusCode == 201 || response.statusCode == 200;
  }
}