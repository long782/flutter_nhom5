import 'package:flutter/material.dart';

class Myplace extends StatelessWidget {
  const Myplace({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: myBody(),
      appBar: AppBar(
        title: Center(child: Text("Bài 1")),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }

  Widget myBody() {
    return SingleChildScrollView(child: Column(children: [block1(), block2(), block3(), block4()]));
  }
}

Widget block1() {
  const src =
      "https://png.pngtree.com/background/20230427/original/pngtree-sunset-with-sand-dunes-in-the-desert-picture-image_2497781.jpg";

  return SizedBox(height: 350, child: Image.network(src, fit: BoxFit.cover));
}

Widget block2() {
  return Padding(
    padding: const EdgeInsets.all(20.0),
    child: Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                "Hoang Mạc",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              SizedBox(height: 8),
              Text(
                "Sahara",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ],
          ),
        ),

        Row(
          children: const [
            Icon(Icons.star, color: Colors.red),
            SizedBox(width: 4),
            Text("5"),
          ],
        ),
      ],
    ),
  );
}

Widget block3() {
  return Padding(
    padding: const EdgeInsets.all(25.0),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Column(children: [Icon(Icons.phone), Text("call")]),
        Column(children: [Icon(Icons.near_me), Text("call")]),
        Column(children: [Icon(Icons.share), Text("call")]),
      ],
    ),
  );
}

Widget block4() {
  return Padding(
    padding: const EdgeInsets.all(25.0),
    child: Text(
      "Sahara (tiếng Ả Rập: الصحراء الكبرى, aṣ-Ṣaḥrāʾ al-Kubrā , nghĩa là sa mạc lớn) là sa mạc lớn nhất trên Trái Đất, là hoang mạc lớn thứ 3 trên Trái Đất (sau Châu Nam Cực và Bắc Cực), với diện tích hơn 9.000.000 km², xấp xỉ diện tích của Hoa Kỳ và Trung Quốc. Sahara ở phía bắc châu Phi và có tới 2,5 triệu năm tuổi.",
    ),
  );
}
