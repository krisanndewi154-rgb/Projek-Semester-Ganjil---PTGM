import 'package:flutter/material.dart';

void main() {
  runApp(TabHeadset());
}

class TabHeadset extends StatelessWidget {
  //----model inisialisasi---
  final List<DataHeadset> headset = [
    DataHeadset(
      nama: 'Krisan',
      merk: 'Soundcore Liberty 4 NC',
      harga: 'Rp999.000-Rp1.200.000',

    ),
    DataHeadset(
      nama: 'Alan',
      merk: 'Nothing Ear (a)',
      harga: 'Rp1.400.000-Rp1.700.000',
    ),
    DataHeadset(
      nama: 'Vreesa',
      merk: 'Samsung Galaxy Buds2 Pro',
      harga: 'Rp1.500.000-Rp2.799.000',
    ),
    DataHeadset(
      nama: 'Adit',
      merk: 'Jabra Elite 8 Active',
      harga: 'Rp2.700.000-Rp3.400.000',
    ),
    DataHeadset(
      nama: 'Atma',
      merk: 'Huawei FreeBuds Pro 3',
      harga: 'Rp2.900.000-Rp3.200.000',
    ),
    DataHeadset(
      nama: 'Satria',
      merk: 'Apple AirPods Pro (Gen 2)',
      harga: 'Rp3.200.000-Rp4.000.000',
    ),
    DataHeadset(
      nama: 'Jovien',
      merk: 'Sony WF-1000XM5',
      harga: 'Rp3.500.000-Rp4.200.000',
    ),
    DataHeadset(
      nama: 'Rafa',
      merk: 'JBL Tour Pro 2',
      harga: 'Rp3.500.000-Rp4.300.000',
    ),
    DataHeadset(
      nama: 'Sulil',
      merk: 'Bose QuietComfort Ultra Earbuds',
      harga: 'Rp4.500.000-Rp5.000.000',
    ),
    DataHeadset(
      nama: 'Kolis',
      merk: 'Sennheiser Momentum True Wireless 4',
      harga: 'Rp5.000.000-Rp5.500.000',
    ),
    DataHeadset(
      nama: 'Kalio',
      merk: 'Jabra Elite 8 Active',
      harga: 'Rp1.500.000-Rp2.799.000',
    ),
    DataHeadset(
      nama: 'Yuna',
      merk: 'Soundcore Liberty 4 NC',
      harga: 'Rp1.500.000-Rp2.799.000',
    ),
  ];
  //----batas inisialisasi----

  TabHeadset({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: headset.length,
      itemBuilder: (context, index) {
        //mengambil data dari siswa
        final hs = headset[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 2,
          color: const Color.fromARGB(255, 133, 154, 190),
          child: ListTile(
            title: Text(hs.nama),
            subtitle: Text(
              'headset yg dimiliki: ${hs.merk} - ${hs.harga}',
            ),
            onTap: () {
              _alertDialog(context, hs.nama);
            },
          ),
        );
      },
    );
  }
}

//class model
class DataHeadset {
  final String nama;
  final String merk;
  final String harga;

  //constructor
  DataHeadset({
    required this.nama,
    required this.merk,
    required this.harga,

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
          '${nama} memiliki headset pilihan dengan merk dan harga yg setara kualitasnya.',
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
