import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Bai10/news.dart';
import 'package:http/http.dart' as http;

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<News>> newsList;

  Future<List<News>> fetchNews() async {
    const url =
        "https://newsapi.org/v2/top-headlines?sources=techcrunch&apiKey=1c867e6543864c8f8e0dcbd9d4841dc1";
    final response = await http.get(Uri.parse(url));
    final body = jsonDecode(response.body);
    List articles = body["articles"];
    return articles.map((e) => News.fromJson(e)).toList();
  }

  @override
  void initState() {
    super.initState();
    newsList = fetchNews();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("Tin Tức")),
        backgroundColor: Colors.blue,
      ),
      body: FutureBuilder<List<News>>(
        future: newsList,
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final list = snapshot.data!;
          return GridView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: list.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3, 
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 0.75, 
            ),
            itemBuilder: (context, index) {
              final item = list[index];
              return InkWell(
                onTap: () =>
                    Navigator.pushNamed(context, '/detail', arguments: item),
                child: Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  elevation: 3,
                  child: Column(
                    children: [
                      // ẢNH
                      Expanded(
                        child: ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(12)),
                          child: item.urlToImage.isEmpty
                              ? Container(
                                  color: Colors.grey[300],
                                  child: const Center(
                                      child: Icon(Icons.image_not_supported)),
                                )
                              : Image.network(
                                  item.urlToImage,
                                  fit: BoxFit.cover,
                                ),
                        ),
                      ),
 
                      Padding(
                        padding: const EdgeInsets.all(8),
                        child: Text(
                          item.title,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}