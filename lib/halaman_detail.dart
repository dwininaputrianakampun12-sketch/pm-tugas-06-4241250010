
import 'package:flutter/material.dart';
import 'data.dart';

class HalamanDetail extends StatelessWidget {
  final Destinasi destinasi;

  const HalamanDetail({
    super.key,
    required this.destinasi,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(destinasi.nama),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final lebar = constraints.maxWidth;
          
          final gambar = Stack(
            children: [
              Container(
                width: double.infinity,
                height: 280,
                color: destinasi.warna,
                child: Icon(
                  destinasi.ikon,
                  size: 110,
                ),
              ),
              Positioned(
                left: 16,
                bottom: 16,
                child: Chip(
                  label: Text(destinasi.kategori),
                  backgroundColor: Colors.white,
                ),
              ),
            ],
          );

          final informasi = Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  destinasi.nama,
                  style: Theme.of(context)
                      .textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                Text('Lokasi: ${destinasi.lokasi}'),
                const SizedBox(height: 12),
                Text(
                  destinasi.deskripsi,
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 16),
                Text(
                  'Harga tiket: ${destinasi.hargaTiket}',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          );

          if (lebar < 700) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  gambar,
                  informasi,
                ],
              ),
            );
          }

          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 5,
                    child: gambar,
                  ),
                  Expanded(
                    flex: 4,
                    child: informasi,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
