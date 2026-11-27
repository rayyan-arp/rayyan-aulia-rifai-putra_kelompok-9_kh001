import 'package:flutter/material.dart';
import 'kartu_mahasiswa.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Kartu Mahasiswa UNY',
      home: Scaffold(
        // Latar belakang warna pastel
        backgroundColor: const Color(0xFFE8F1F5),
        body: const Center(
          child: KartuMahasiswa(
            nama: 'Rayyan Aulia Rifai Putra',
            nim: '20240801131',
            jurusan: 'PJKO Olahraga UNY',
          ),
        ),
      ),
    );
  }
}