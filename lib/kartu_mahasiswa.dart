import 'package:flutter/material.dart';

class KartuMahasiswa extends StatelessWidget {
  final String nama;
  final String nim;
  final String jurusan;

  // Constructor menerima 3 parameter wajib
  const KartuMahasiswa({
    super.key,
    required this.nama,
    required this.nim,
    required this.jurusan,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 320.0, // Lebar 320.0
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: Colors.white, // Warna latar belakang putih
        borderRadius: BorderRadius.circular(16.0), // Sudut melengkung 16.0
        boxShadow: [
          // Bayangan halus (boxShadow)
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10.0,
            spreadRadius: 2.0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Header Kartu
          const Center(
            child: Text(
              'KARTU MAHASISWA UNY',
              style: TextStyle(
                fontSize: 16.0,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent,
                letterSpacing: 1.2,
              ),
            ),
          ),
          const SizedBox(height: 12),
          const Divider(thickness: 1.5),

          // Nama
          const SizedBox(height: 8.0),
          const Text(
            'Nama',
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.grey,
            ),
          ),
          Text(
            nama,
            style: const TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8.0),
          const Divider(),

          // NIM
          const SizedBox(height: 8.0),
          const Text(
            'NIM',
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.grey,
            ),
          ),
          Text(
            nim,
            style: const TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8.0),
          const Divider(),

          // Jurusan
          const SizedBox(height: 8.0),
          const Text(
            'Jurusan',
            style: TextStyle(
              fontSize: 12.0,
              color: Colors.grey,
            ),
          ),
          Text(
            jurusan,
            style: const TextStyle(
              fontSize: 15.0,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}