import 'package:flutter/material.dart';
import 'package:tugas6/models/film.dart';

Widget buildGridView(){
  Film bebas = Film();
  return GridView.builder(
    itemCount: bebas.dataFilm.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: 2,
      crossAxisSpacing: 10,
      mainAxisSpacing: 10
      ), 
    itemBuilder: (context, index) {
      final tampung = bebas.dataFilm[index];
      return Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Image.network(
                tampung['poster']!,
                // fit : BoxFit.cover,
              ),  
            ),
            Text(
              tampung['judul']!,
              textAlign: TextAlign.center,
            )
          ],
        ),
      );
    },
    );
}