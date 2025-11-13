import 'package:flutter/material.dart';
import 'package:tugas6/models/film.dart';


Widget buildListView(){
  Film bebas = Film();
  return ListView.builder(
    itemCount: bebas.dataFilm.length,
    itemBuilder: (context, index) {
      final tampung = bebas.dataFilm[index];
      return Card(
        margin: EdgeInsets.all(5),
        child: ListTile(
          leading: Image.network(
            tampung['poster']?? 'tidak ada gambar',
            width: 100,
            fit: BoxFit.cover,
          ),
          title: Text(tampung['judul']!),
        ),
      );
    }, 
    );
}