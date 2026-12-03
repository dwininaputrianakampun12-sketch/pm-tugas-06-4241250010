
import 'package:flutter/material.dart';

class Destinasi {
  final int id;
  final String nama;
  final String lokasi;
  final String kategori;
  final String deskripsi;
  final String hargaTiket;
  final IconData ikon;
  final Color warna;

  const Destinasi({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.kategori,
    required this.deskripsi,
    required this.hargaTiket,
    required this.ikon,
    required this.warna,
  });
}

const List<Destinasi> daftarDestinasi = [
  Destinasi(
    id: 1,
    nama: 'Danau Toba',
    lokasi: 'Kabupaten Toba',
    kategori: 'Wisata Alam',
    deskripsi: 'Danau vulkanik terbesar di Indonesia dengan pemandangan alam yang indah dan Pulau Samosir di tengahnya.',
    hargaTiket: 'Gratis',
    ikon: Icons.landscape,
    warna: Color(0xFF80CBC4),
  ),
  Destinasi(
    id: 2,
    nama: 'Bukit Lawang',
    lokasi: 'Kabupaten Langkat',
    kategori: 'Wisata Alam',
    deskripsi: 'Destinasi wisata alam yang terkenal dengan hutan tropis dan habitat orangutan Sumatera.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.forest,
    warna: Color(0xFFA5D6A7),
  ),
  Destinasi(
    id: 3,
    nama: 'Berastagi',
    lokasi: 'Kabupaten Karo',
    kategori: 'Wisata Pegunungan',
    deskripsi: 'Kawasan dataran tinggi dengan udara sejuk serta pemandangan Gunung Sibayak dan Gunung Sinabung.',
    hargaTiket: 'Gratis',
    ikon: Icons.terrain,
    warna: Color(0xFFFFCC80),
  ),
  Destinasi(
    id: 4,
    nama: 'Istana Maimun',
    lokasi: 'Kota Medan',
    kategori: 'Wisata Sejarah',
    deskripsi: 'Bangunan bersejarah peninggalan Kesultanan Deli yang memiliki arsitektur khas Melayu, Islam, dan Eropa.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.account_balance,
    warna: Color(0xFFFFE082),
  ),
  Destinasi(
    id: 5,
    nama: 'Air Terjun Sipiso-piso',
    lokasi: 'Kabupaten Karo',
    kategori: 'Wisata Alam',
    deskripsi: 'Air terjun tinggi dengan panorama alam yang menghadap kawasan Danau Toba.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.waterfall_chart,
    warna: Color(0xFF90CAF9),
  ),
  Destinasi(
    id: 6,
    nama: 'Tangkahan',
    lokasi: 'Kabupaten Langkat',
    kategori: 'Wisata Alam',
    deskripsi: 'Kawasan ekowisata dengan hutan tropis, sungai jernih, dan keanekaragaman hayati.',
    hargaTiket: 'Rp10.000',
    ikon: Icons.nature,
    warna: Color(0xFFC5E1A5),
  ),
];

Destinasi? cariDestinasi(int id) {
  for (final destinasi in daftarDestinasi) {
    if (destinasi.id == id) {
      return destinasi;
    }
  }
  return null;
}
