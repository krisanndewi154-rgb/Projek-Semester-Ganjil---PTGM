import 'package:flutter/material.dart';

void main() {
  runApp(TabRadio());
}

class TabRadio extends StatelessWidget {
  //----model inisialisasi---
  final List<DataRadio> radio = [
    DataRadio(
      saluran: 'Prambors FM (102.2 FM Jakarta)',
      kualitas: 'Jernih (FM Stereo) & Digital streaming. Paling hits untuk anak muda.',
      warna: 'Kuning & Hitam',
    ),
    DataRadio(
      saluran: 'Gen FM (98.7 FM Jakarta)',
      kualitas: 'FM Stereo stabil. Fokus ke lagu-lagu pop Indonesia kekinian.',
      warna: 'Merah & Kuning Terang',
    ),
    DataRadio(
      saluran: 'Hard Rock FM (87.6 FM Jakarta)',
      kualitas: 'Audio bass mantap. Membahas gaya hidup dan musik hits internasional.',
      warna: 'Hitam & Merah Tua',
    ),
    DataRadio(
      saluran: 'Trax FM (101.4 FM Jakarta)',
      kualitas: 'Sangat jernih. Sering memutar genre R&B, Hip Hop, dan Pop masa kini.',
      warna: 'Oranye & Biru',
    ),
    DataRadio(
      saluran: 'Jak FM (101.0 FM Jakarta)',
      kualitas: 'Stabil untuk musik pop santai dan obrolan pagi yang seru.',
      warna: 'Biru & Kuning',
    ),
    DataRadio(
      saluran: 'Ardan FM (105.9 FM Bandung)',
      kualitas: 'Kualitas FM mantap, stasiun favorit anak muda Bandung dan sekitarnya.',
      warna: 'Kuning & Hitam',
    ),
    DataRadio(
      saluran: 'Mustang FM (88.0 FM Jakarta)',
      kualitas: 'Resolusi siaran tinggi, cocok buat dengerin tren lagu-lagu terbaru.',
      warna: 'Biru Muda & Putih',
    ),
    DataRadio(
      saluran: 'Bahana FM (101.8 FM Jakarta)',
      kualitas: 'Audio hangat dan jernih. Pilihan tepat untuk bersantai.',
      warna: 'Hijau & Putih',
    ),
    DataRadio(
      saluran: 'Global Radio (88.4 FM Jakarta)',
      kualitas: 'Siaran jernih, asik buat menemani tugas sekolah atau aktivitas harian.',
      warna: 'Merah, Putih & Biru',
    ),
    DataRadio(
      saluran: 'EBS FM (105.9 FM Surabaya)',
      kualitas: 'Kualitas siaran prima, pilihan utamanya anak muda Surabaya.',
      warna: 'Merah Terang & Hitam',
    ),
  ];
  //----batas inisialisasi----

  TabRadio({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: radio.length,
      itemBuilder: (context, index) {
        //mengambil data dari siswa
        final rd = radio[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 2,
          color: const Color.fromARGB(255, 161, 195, 255),
          child: ListTile(
            title: Text(rd.saluran),
            subtitle: Text(
              'headset yg dimiliki: ${rd.saluran} - ${rd.kualitas} - ${rd.warna}',
            ),
            onTap: () {
              _alertDialog(context, rd.saluran);
            },
          ),
        );
      },
    );
  }
}

//class model
class DataRadio {
  final String saluran;
  final String kualitas;
  final String warna;

  //constructor
  DataRadio({
    required this.saluran,
    required this.kualitas,
    required this.warna,
  });
}

// Alert Dialog Data
void _alertDialog(BuildContext context, String nama) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Detail Siswa'),
        content: Text(
          '${nama} pilihan keluarga dipagi hari sambil menemani mereka memulai hari.',
        ),
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text('Tutup'),
          ),
        ],
      );
    },
  );
}
