import 'dart:convert';
import 'package:flutter_application_1/Bai11/user.dart';
import 'package:http/http.dart' as http;


Future<User?> fetchProfile(String token) async {
  final url = Uri.parse('https://dummyjson.com/auth/me');

  final response = await http.get(
    url,
    headers: {
      'Authorization': 'Bearer $token',
      'Content-Type': 'application/json',
    },
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return User.fromJson(data);
  } else {
    print('Lỗi lấy profile: ${response.body}');
    return null;
  }
}
