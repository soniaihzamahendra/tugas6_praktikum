import 'package:flutter/material.dart';
import 'package:tugas6/models/film.dart';
import 'package:tugas6/screens/detailpage.dart';

Widget buildGridView() {
  Film bebas = Film();
  return GridView.builder(
    itemCount: bebas.dataFilm.length,
    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10,
    ),
    itemBuilder: (context, index) {
      final tampung = bebas.dataFilm[index];
      return GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => DetailPage(
                judul: tampung['judul']!,
                poster: tampung['poster']!,
                sinopsis: tampung['sinopsis']!,
              ),
            ),
          );
        },
        child: Card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.network(
                  tampung['poster']!,
                  fit: BoxFit.cover,
                ),
              ),
              Text(
                tampung['judul']!,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    },
  );
}
