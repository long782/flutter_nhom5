import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class Menu extends StatelessWidget {
  const Menu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Danh sách bài tập")),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 1"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai1');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 2"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai2');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 3"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai3');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 4"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai4');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 5"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai5');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 6"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai6');
              },
            ),



            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 7"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai7');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 8"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai8');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 9"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai9');
              },
            ),

            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 10"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai10');
              },
            ),
            ListTile(
              leading: const Icon(Icons.book),
              title: const Text("Bài tập 11"),
              onTap: () {
                Navigator.pop(context);
                Navigator.pushNamed(context, '/bai11');
              },
            ),
          ],
        ),
      ),

      body: Center(
        child: GestureDetector(
          onTap: () async {
            await launchUrl(
              Uri.parse('https://github.com/long782/Flutter.git'),
              mode: LaunchMode.externalApplication,
            );
          },
          child: const Text(
            'https://github.com/long782/Flutter.git',
            style: TextStyle(
              fontSize: 18,
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ),
    );
  }
}
