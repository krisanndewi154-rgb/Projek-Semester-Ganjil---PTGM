import 'package:flutter/material.dart';

void main() {
  runApp(TabComputer());
}

class TabComputer extends StatelessWidget {
  //----model inisialisasi---
  final List<DataKomputer> komputer = [
    DataKomputer(
      nama: 'Krisan',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Alan',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Vreesa',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Adit',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Satria',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Delillah',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Yopayyy',
      sistem: 'Windows 12 Pro',
      ram: '64 GB DDRS',
      penyimpanan: 'SSD NVME 2 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Rasyaaa',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Ivan',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Dewi',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Cindy',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Rika',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
    DataKomputer(
      nama: 'Alfin',
      sistem: 'Windows 11 Pro',
      ram: '32 GB DDRS',
      penyimpanan: 'SSD 1 TB',
      processor: 'Ryzenn 9',
    ),
  ];
  //----batas inisialisasi----

  TabComputer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: komputer.length,
      itemBuilder: (context, index) {
        //mengambil data dari siswa
        final pc = komputer[index];

        //tampilan data 'siswa'
        return Card(
          margin: EdgeInsets.symmetric(vertical: 8, horizontal: 16),
          elevation: 2,
          color: const Color.fromARGB(255, 130, 176, 255),
          child: ListTile(
            title: Text(pc.nama),
            subtitle: Text(
              'Komputer yg dimiliki: ${pc.sistem} - ${pc.ram} - ${pc.penyimpanan} - ${pc.processor}',
            ),
            onTap: () {
              _alertDialog(context, pc.nama);
            },
          ),
        );
      },
    );
  }
}

//class model
class DataKomputer {
  final String nama;
  final String sistem;
  final String ram;
  final String penyimpanan;
  final String processor;

  //constructor
  DataKomputer({
    required this.nama,
    required this.sistem,
    required this.ram,
    required this.penyimpanan,
    required this.processor,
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
          '${nama} adalah siswa di SMK, dengan detail komputer yg cocok untuk kegiatan sekolah',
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
