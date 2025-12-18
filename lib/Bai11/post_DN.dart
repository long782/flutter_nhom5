import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Bai11/profile.dart';
import 'package:http/http.dart' as http;

class FormDn2 extends StatefulWidget {
  const FormDn2({super.key});

  @override
  State<FormDn2> createState() => _FormDn2();
}

String? globalToken;

class _FormDn2 extends State<FormDn2> {
  bool _obscureText = true;

  final TextEditingController _userController = TextEditingController();
  final TextEditingController _passController = TextEditingController();

  Future<String?> loginAndGetToken(String username, String password) async {
    final url = Uri.parse("https://dummyjson.com/auth/login");

    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": username, // emilys
        "password": password, // emilyspass
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      return data["accessToken"];
    } else {
      print("Lỗi login: ${response.body}");
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text("Form Đăng nhập")),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 30,
              end: 30,
              bottom: 30,
            ),
            child: TextField(
              controller: _userController,
              decoration: const InputDecoration(
                hintText: 'Họ tên',
                prefixIcon: Icon(Icons.person),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsetsDirectional.only(
              start: 30,
              end: 30,
              bottom: 30,
            ),
            child: TextField(
              controller: _passController,
              obscureText: _obscureText,
              decoration: InputDecoration(
                hintText: 'Nhập mật khẩu',
                prefixIcon: const Icon(Icons.lock_outline),
                suffixIcon: IconButton(
                  icon: _obscureText
                      ? const Icon(Icons.visibility_outlined)
                      : const Icon(Icons.visibility_off),
                  onPressed: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),

          ElevatedButton.icon(
            onPressed: () async {
              final username = _userController.text.trim();
              final password = _passController.text.trim();

              if (username.isEmpty || password.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Vui lòng nhập đủ thông tin")),
                );
                return;
              }

              final token = await loginAndGetToken(username, password);

              if (token != null) {
                // print("Token: $token");

                // ScaffoldMessenger.of(context).showSnackBar(
                //   SnackBar(content: Text("Đăng nhập thành công! Token: $token")),
                // );

                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => Profile(token: token)),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Đăng nhập thất bại")),
                );
              }
            },
            icon: const Icon(Icons.login),
            label: const Text('Đăng nhập'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
              minimumSize: const Size(300, 50),
              textStyle: const TextStyle(fontSize: 16),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
