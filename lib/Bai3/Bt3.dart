import 'package:flutter/material.dart';

class MyBT3 extends StatelessWidget {
  const MyBT3({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Bài 3")),
        backgroundColor: Colors.blue,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: myBody(),
    );
  }

  Widget myBody() {
    return SingleChildScrollView(
      child: Column(
        children: [
          block1(),
          SizedBox(height: 30),
          block2(),
          SizedBox(height: 20),
          block3(),
          SizedBox(height: 30),
          block4(),
          SizedBox(height: 20),
          block5(),
        ],
      ),
    );
  }

  Widget block1() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Padding(padding: const EdgeInsets.all(8.0), child: Icon(Icons.share)),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(Icons.shape_line),
        ),
      ],
    );
  }

  Widget block2() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
      child: Align(
        alignment: Alignment.centerLeft,
        child: RichText(
          text: TextSpan(
            text: " Welcome,\n",
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            children: [
              TextSpan(
                text: " Charlie",
                style: TextStyle(
                  fontSize: 40,
                  color: Colors.black,
                  fontWeight: FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget block3() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: SizedBox(
        child: TextField(
          decoration: InputDecoration(
            hintText: "Search",
            prefixIcon: Icon(Icons.search),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),

            fillColor: Colors.blue,
          ),
        ),
      ),
    );
  }

  Widget block4() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: Align(
        child: Text(
          "Saved Placed",
          style: TextStyle(fontSize: 30),
          textAlign: TextAlign.start,
        ),
        alignment: Alignment.topLeft,
      ),
    );
  }

  Widget block5() {
    return Padding(
      padding: const EdgeInsets.all(15.0),
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,

        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),

        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/img/a1.png', fit: BoxFit.cover),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/img/a2.png', fit: BoxFit.cover),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade400, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/img/a3.png', fit: BoxFit.cover),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white, width: 1),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset('assets/img/a4.png', fit: BoxFit.cover),
            ),
          ),
        ],
      ),
    );
  }
}
