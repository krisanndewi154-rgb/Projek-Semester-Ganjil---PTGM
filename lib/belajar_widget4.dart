import 'package:flutter/material.dart';

void main() {
  runApp(BelajarWidget4());
}

class BelajarWidget4 extends StatelessWidget {
  //----model inisialisasi---
  final List<DataSiswa> siswa = [
    DataSiswa(nama: 'krisan', kelas: 'XI', jurusan: 'erpeel'),
  ];
  //----batas inisialisasi----

  BelajarWidget4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: const Color.fromARGB(255, 0, 7, 15),
      home: Scaffold(
        appBar: AppBar(title: const Text('DataPekerja')),
        body: ListView.builder(
          itemCount: siswa.length,
          itemBuilder: (context, index) {
            //mengambil data dari siswa
            final murid = siswa[index];

            //tampilan data 'siswa'
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              elevation: 2,
              color: const Color.fromARGB(255, 54, 121, 236),
              child: ListTile(
                title: Text(murid.nama),
                subtitle: Text('kelas: ${murid.kelas} - ${murid.jurusan}'),
                onTap: (){
                  _alertDialog(context, murid.nama);
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

//class model
class DataSiswa {
  final String nama;
  final String kelas;
  final String jurusan;

  //constructor
  DataSiswa({required this.nama, required this.kelas, required this.jurusan});
}

// Alert Dialog Data
void _alertDialog(BuildContext context, String nama) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        title: Text('Detail Siswa'),
        content: Text('${nama} adalah siswa di SMK'),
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
