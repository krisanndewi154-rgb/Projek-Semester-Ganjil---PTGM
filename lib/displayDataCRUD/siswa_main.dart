import 'package:flutter/material.dart';
import 'package:projek_1/displayDataCRUD/siswa_model.dart';

void main() {
  runApp(DataCRUD());
}

//Halaman Utama
class DataCRUD extends StatelessWidget {
  const DataCRUD({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Data Siswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueGrey),
        useMaterial3: true,
      ),
      home: DataSiswa(),
    );
  }
}

//Halaman Data Siswa
class DataSiswa extends StatefulWidget {
  const DataSiswa({super.key});

  @override
  State<DataSiswa> createState() => _DataSiswaState();
}

class _DataSiswaState extends State<DataSiswa> {
  final _formkey = GlobalKey<FormState>();

  //Menyimpan Data Siswa Sementara
  final List<Siswa> daftarSiswa = [];

  //controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlKelas = TextEditingController();
  final TextEditingController ctrlJurusan = TextEditingController();
  final TextEditingController ctrlSekolah = TextEditingController();
  final TextEditingController ctrlAlamat = TextEditingController();

  @override
  void dispose() {
    //dispose controller
    ctrlNama.dispose();
    ctrlKelas.dispose();
    ctrlJurusan.dispose();
    ctrlSekolah.dispose();
    ctrlAlamat.dispose();
    super.dispose();
  }

  //fungsi memebersihkan form
  void resetForm() {
    ctrlNama.clear();
    ctrlKelas.clear();
    ctrlJurusan.clear();
    ctrlSekolah.clear();
    ctrlAlamat.clear();
  }

  //create dan update
  void tampilForm(int? index) {
    resetForm();

    //jika index ada,berarti UPDATE
    if (index != null) {
      final siswa = daftarSiswa[index];
      ctrlNama.text = siswa.nama;
      ctrlKelas.text = siswa.kelas;
      ctrlJurusan.text = siswa.jurusan;
      ctrlSekolah.text = siswa.sekolah;
      ctrlAlamat.text = siswa.alamat;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(index == null ? 'Tambah Data Siswa' : 'Edit Data Siswa'),
          content: SingleChildScrollView(
            child: Form(
              key: _formkey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 5. Form Field
                  TextFormField(
                    controller: ctrlNama,
                    decoration: InputDecoration(
                      labelText: 'Nama',
                      prefixIcon: Icon(Icons.person),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Nama tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlKelas,
                    decoration: InputDecoration(
                      labelText: 'Kelas',
                      prefixIcon: Icon(Icons.class_),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Kelas tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlJurusan,
                    decoration: InputDecoration(
                      labelText: 'Jurusan',
                      prefixIcon: Icon(Icons.code),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Jurusan tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlSekolah,
                    decoration: InputDecoration(
                      labelText: 'Sekolah',
                      prefixIcon: Icon(Icons.school),
                      border: OutlineInputBorder(),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Sekolah tidak boleh kosong';
                      }
                    },
                  ),
                  TextFormField(
                    controller: ctrlAlamat,
                    maxLines: 3,
                    decoration: InputDecoration(
                      labelText: 'Alamat',
                      prefixIcon: Icon(Icons.location_on),
                      border: OutlineInputBorder(),
                      alignLabelWithHint: true,
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Alamat tidak boleh kosong';
                      }
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            ElevatedButton(
              onPressed: () {
                //Validasi Form
                if (!_formkey.currentState!.validate()) {
                  return;
                }

                setState(() {
                  final siswaBaru = Siswa(
                    nama: ctrlNama.text.trim(),
                    kelas: ctrlKelas.text.trim(),
                    jurusan: ctrlJurusan.text.trim(),
                    sekolah: ctrlSekolah.text.trim(),
                    alamat: ctrlAlamat.text.trim(),
                  );

                  if (index == null) {
                    //tambah data (CREATE)
                    daftarSiswa.add(siswaBaru);
                  } else {
                    //ubah data (UPDATE)
                    daftarSiswa[index] = siswaBaru;
                  }
                });

                Navigator.pop(dialogContext);
              },
              child: Text('Simpan'),
            ),
          ],
        );
      },
    );
  }

  //Delete Data
  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('Hapus Data'),
          content: Text('Apakah Anda Yakin Ingin Menghapus Data Ini?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text('Batal'),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  daftarSiswa.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  //delete data
  void HapusData(int index) {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Data'),
          content: const Text('Apakah Anda Yakin Ingin Menghapus Data Ini?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                setState(() {
                  daftarSiswa.removeAt(index);
                });
                Navigator.pop(dialogContext);
              },
              child: const Text('Hapus'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Data Siswa')),
      body: ListView.builder(
        padding: EdgeInsets.all(8),
        itemCount: daftarSiswa.length,
        itemBuilder: (context, index) {
          final siswa = daftarSiswa[index];
          return Card(
            margin: EdgeInsets.only(bottom: 12),
            elevation: 3,
            child: Padding(
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      CircleAvatar(child: Icon(Icons.person)),
                      SizedBox(width: 12),
                      Expanded(child: Text(siswa.nama)),
                      IconButton(
                        tooltip: 'Edit',
                        onPressed: () {
                          tampilForm(index);
                        },
                        icon: Icon(Icons.edit, color: Colors.blue),
                      ),
                      IconButton(
                        tooltip: 'Hapus',
                        onPressed: () {
                          hapusData(index);
                        },
                        icon: Icon(Icons.delete, color: Colors.red),
                      ),
                    ],
                  ),
                  Divider(),
                  _itemDetail('Nama', siswa.nama),
                  _itemDetail('Kelas', siswa.kelas),
                  _itemDetail('Jurusan', siswa.jurusan),
                  _itemDetail('Sekolah', siswa.sekolah),
                  _itemDetail('Alamat', siswa.alamat),
                ],
              ),
            ),
          );
        },
      ),
      //tombol tambah data
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        label: Text('Tambah Data'),
        icon: Icon(Icons.add),
      ),
    );
  }
}

//widget untuk menampilkan data siswa
Widget _itemDetail(String label, String value) {
  return Padding(
    padding: EdgeInsets.symmetric(vertical: 4),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 100, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
