import 'package:flutter/material.dart';

class MyClassroom extends StatelessWidget {
  const MyClassroom({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Bài 2")),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      backgroundColor: Colors.grey.shade200,
      body: SingleChildScrollView(child: Column(children: [block1()])),
    );
  }

  Widget block1() {
    final List<Map<String, dynamic>> courses = [
      {
        "title": "XML và ứng dụng - Nhóm 1",
        "code": "2025-2026.1.TIN4583.001",
        "students": 58,
        "image":
            "http://images.unsplash.com/photo-1438382458652-54431bf59e01?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=1080&fit=max",
      },
      {
        "title": "Lập trình ứng dụng cho các thiết bị di động",
        "code": "2025-2026.1.TIN4403.006",
        "students": 55,
        "image":
            "https://images.unsplash.com/photo-1585409677983-0f6c41ca9c3b?ixlib=rb-4.0.3&ixid=MnwxMjA3fDB8MHxleHBsb3JlLWZlZWR8M3x8fGVufDB8fHx8&w=1000&q=80",
      },
      {
        "title": "Lập trình ứng dụng cho các thiết bị di động",
        "code": "2025-2026.1.TIN4403.005",
        "students": 52,
        "image":
            "http://images.unsplash.com/photo-1438382458652-54431bf59e01?ixlib=rb-1.2.1&q=80&fm=jpg&crop=entropy&cs=tinysrgb&w=1080&fit=max",
      },
      {
        "title": "Lập trình ứng dụng cho các thiết bị di động",
        "code": "2025-2026.1.TIN4403.004",
        "students": 50,
        "image":
            "http://images.unsplash.com/photo-1543373014-cfe4f4bc1cdf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=MXwxMjA3fDB8MXxzZWFyY2h8Mnx8aGlnaCUyMHJlcyUyMHdhbGxwYXBlcnx8MHx8fA&ixlib=rb-1.2.1&q=80&w=1080",
      },
      {
        "title": "Lập trình ứng dụng cho các thiết bị di động",
        "code": "2025-2026.1.TIN4403.003",
        "students": 52,
        "image":
            "http://images.unsplash.com/photo-1543373014-cfe4f4bc1cdf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&ixid=MXwxMjA3fDB8MXxzZWFyY2h8Mnx8aGlnaCUyMHJlcyUyMHdhbGxwYXBlcnx8MHx8fA&ixlib=rb-1.2.1&q=80&w=1080",
      },
    ];

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(children: courses.map((c) => buildCourseCard(c)).toList()),
    );
  }

  Widget buildCourseCard(Map<String, dynamic> c) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        image: c["image"] != null
            ? DecorationImage(
                image: NetworkImage(c["image"]),
                fit: BoxFit.cover,
              )
            : null,
        color: c["image"] == null ? c["color"] : null,
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.55),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c["title"],
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    c["code"],
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                  const SizedBox(height: 27),
                  Text(
                    "${c["students"]} học viên",
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.more_horiz, color: Colors.white),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}
