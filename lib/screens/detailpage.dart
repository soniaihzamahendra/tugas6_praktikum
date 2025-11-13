import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String judul;
  final String poster;
  final String sinopsis;

  const DetailPage({
    super.key,
    required this.judul,
    required this.poster,
    required this.sinopsis,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(judul),
        backgroundColor: Colors.tealAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.network(poster, height: 300, fit: BoxFit.cover),
            const SizedBox(height: 20),
            Text(
              judul,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              sinopsis,
              style: const TextStyle(fontSize: 16),
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
