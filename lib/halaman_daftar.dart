
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'data.dart';

class HalamanDaftar extends StatelessWidget {
  const HalamanDaftar({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Wisata Sumatera Utara'),
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          int jumlahKolom;

          if (constraints.maxWidth < 600) {
            jumlahKolom = 2;
          } else if (constraints.maxWidth < 1000) {
            jumlahKolom = 3;
          } else {
            jumlahKolom = 4;
          }

          return GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: jumlahKolom,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.9,
            ),
            itemCount: daftarDestinasi.length,
            itemBuilder: (context, index) {
              final destinasi = daftarDestinasi[index];

              return Card(
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () {
                    context.push('/destinasi/${destinasi.id}');
                  },
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Container(
                          width: double.infinity,
                          color: destinasi.warna,
                          child: Icon(
                            destinasi.ikon,
                            size: 55,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              destinasi.nama,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              destinasi.lokasi,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 4),
                            Text(
                              destinasi.hargaTiket,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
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
