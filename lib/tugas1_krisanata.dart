import 'package:flutter/material.dart';
void main() {
  runApp(BelajarWidget4());
}
class BelajarWidget4 extends StatelessWidget {
  //----model inisialisasi---
    final List<DataPekerja> pekerjaan = [
      DataPekerja(nama: 'Krisan Dewi', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Vreesa Nathania A', umur: '16', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Alan Kusumandoko', umur: '18', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Cindy Aulia Prestiana', umur: '16', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Rika Wahyu Ning Tyas', umur: '16', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Satria Wahana Gusti', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Fahry Arya', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Muhamad Alfin M. M.', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Ganendra Adrienne K.', umur: '18', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Avryansyah Dwi Wardanis', umur: '18', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Putri Safrina Maharani', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Anevali Redya Viola', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Jhenny Nurindah Trihapsari', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Marisa Purnama Anggraeni', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Vilda Veby Melati', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Mahatma Tribuana', umur: '17', pekerjaan: 'Siswa/Belum Lulus'),
      DataPekerja(nama: 'Delillah', umur: '23', pekerjaan: 'Mahasiswa/Magang'),
      DataPekerja(nama: 'Iwan Majid', umur: '29', pekerjaan: 'Guru SMK'),
      DataPekerja(nama: 'Widya Nastiti', umur: '34', pekerjaan: 'Pegawai Indomaret'),
      DataPekerja(nama: 'Andi Satriyo', umur: '24', pekerjaan: 'Pegawai PT.'),
      DataPekerja(nama: 'Dian Agustin', umur: '18', pekerjaan: 'Siswa/Belum Lulus'),
    ];
    //----batas inisialisasi----
    BelajarWidget4({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      color: const Color.fromARGB(255, 0, 0, 0),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('DataPekerja'),
        ),
        body: ListView.builder(
          itemCount: pekerjaan.length,
          itemBuilder: (context, index) {
            //mengambil data dari siswa
            final murid = pekerjaan[index];

            //tampilan data 'siswa'
            return Card(
              margin: EdgeInsets.symmetric(vertical: 8, horizontal:16),
              elevation: 2, 
              color: const Color.fromARGB(255, 186, 211, 255),
              child: ListTile(
                title: Text(murid.nama),
                subtitle: Text('kelas: ${murid.umur} - ${murid.pekerjaan}'),
              ),
            );
          },
          ),
      ),
    );
  }
}

//class model
class DataPekerja {
  final String nama;
  final String umur;
  final String pekerjaan;

//constructor
  DataPekerja({
    required this.nama,
    required this.umur,
    required this.pekerjaan,
  });
}
