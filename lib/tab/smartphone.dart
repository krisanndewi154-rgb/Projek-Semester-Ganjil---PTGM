import 'package:flutter/material.dart';

void main() {
  runApp(TabSmartphone());
}

class TabSmartphone extends StatelessWidget {
  //----model inisialisasi---
  final List<DataSmartphone> smartphone = [
    DataSmartphone(
      merk: 'Samsung Galaxy S24 Ultra',
      harga: 'Rp 21.999.000',
      warna: 'Titanium Gray, Titanium Black, Titanium Violet',
      penyimpanan: '12GB / 512GB',
    ),
    DataSmartphone(
      merk: 'Apple iPhone 15 Pro Max',
      harga: 'Rp 24.999.000',
      warna: 'Titanium Gray, Titanium Black, Titanium Violet',
      penyimpanan: '8GB / 256GB',
    ),
    DataSmartphone(
      merk: 'Xiaomi 14',
      harga: 'Rp 11.999.000',
      warna: 'Black, White, Jade Green',
      penyimpanan: '12GB / 512GB',
    ),
    DataSmartphone(
      merk: 'OPPO Find N3 Flip',
      harga: 'Rp 15.999.000',
      warna: 'Cream Gold, Sleek Black, Misty Pink',
      penyimpanan: '12GB / 512GB',
    ),
    DataSmartphone(
      merk: 'vivo X100 Pro',
      harga: 'Rp 16.999.000',
      warna: 'Startrail Blue, Asteroid Black',
      penyimpanan: '16GB / 512GB',
    ),
    DataSmartphone(
      merk: 'ASUS ROG Phone 8 Pro',
      harga: 'Rp 19.999.000',
      warna: 'Phantom Black',
      penyimpanan: '16GB / 512GB',
    ),
    DataSmartphone(
      merk: 'Realme 12 Pro+ 5G',
      harga: 'Rp 6.999.000',
      warna: 'Submarine Blue, Navigator Beige',
      penyimpanan: '12GB / 512GB',
    ),
    DataSmartphone(
      merk: 'POCO F6',
      harga: 'Rp 5.499.000',
      warna: 'Black, Green, Titanium',
      penyimpanan: '8GB / 256GB',
    ),
    DataSmartphone(
      merk: 'Infinix GT 20 Pro',
      harga: 'Rp 4.399.000',
      warna: 'Mecha Blue, Mecha Orange, Mecha Silver',
      penyimpanan: '12GB / 256GB',
    ),
    DataSmartphone(
      merk: 'Tecno Camon 30 Premier',
      harga: 'Rp 5.999.000',
      warna: 'Alps Snowy Silver, Hawaii Lava Black',
      penyimpanan: '12GB / 256GB',
    ),
    DataSmartphone(
      merk: 'Samsung Galaxy A55 5G',
      harga: 'Rp 5.999.000',
      warna: 'Awesome Iceblue, Awesome Lilac, Awesome Navy',
      penyimpanan: '8GB / 256GB',
    ),
    DataSmartphone(
      merk: 'Redmi Note 13 Pro 5G',
      harga: 'Rp 4.399.000',
      warna: 'Midnight Black, Ocean Teal, Aurora Purple',
      penyimpanan: '8GB / 256GB',
    ),
  ];
  //----batas inisialisasi----

  TabSmartphone({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: smartphone.length,
      itemBuilder: (context, index) {
        //mengambil data dari siswa
        final hp = smartphone[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 2,
          color: const Color.fromARGB(255, 203, 213, 231),
          child: ListTile(
            title: Text(hp.merk),
            subtitle: Text(
              'headset yg dimiliki: ${hp.merk} - ${hp.harga} - ${hp.warna} - ${hp.penyimpanan}',
            ),
            onTap: () {
              _alertDialog(context, hp.merk);
            },
          ),
        );
      },
    );
  }
}

//class model
class DataSmartphone {
  final String merk;
  final String harga;
  final String warna;
  final String penyimpanan;

  //constructor
  DataSmartphone({
    required this.merk,
    required this.harga,
    required this.warna,
    required this.penyimpanan,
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
          '${nama} dengan harga, pilihan warna dan penyimpanan yg sesuai dengan kebutuhan pembeli.',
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
