import 'package:flutter/material.dart';
import 'article_screen.dart';

class Article {
  final String title;
  final String content;

  const Article(this.title, this.content);
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final articles = const [
    Article("Tin 1", "Nội dung 1"),
    Article("Tin 2", "Nội dung 2"),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News")),
      body: ListView.builder(
        itemCount: articles.length,
        itemBuilder: (_, i) {
          final a = articles[i];
          return Card(
            child: ListTile(
              title: Text(a.title),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ArticleScreen(article: a),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}