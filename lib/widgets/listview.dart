import 'package:flutter/material.dart';
import 'package:tugas6/models/film.dart';
import 'package:tugas6/screens/detailpage.dart';

Widget buildListView() {
  Film bebas = Film();
  return ListView.builder(
    itemCount: bebas.dataFilm.length,
    itemBuilder: (context, index) {
      final tampung = bebas.dataFilm[index];
      return Card(
        margin: const EdgeInsets.all(5),
        child: ListTile(
          leading: Image.network(
            tampung['poster'] ?? '',
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(tampung['judul']!),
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
        ),
      );
    },
  );
}
