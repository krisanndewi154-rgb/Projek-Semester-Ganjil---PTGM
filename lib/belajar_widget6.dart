import 'package:flutter/material.dart';
void main() {
  runApp(const BelajarDisplayData());
}
//class 1
class BelajarDisplayData extends StatelessWidget {
  const BelajarDisplayData({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Belajar Form', home: HalamanDisplay());
  }
}

//class 2
class HalamanDisplay extends StatefulWidget {
  const HalamanDisplay({super.key});

  @override
  State<HalamanDisplay> createState() => _HalamanDisplayState();
}

class _HalamanDisplayState extends State<HalamanDisplay> {
  final _formkey = GlobalKey<FormState>();

  //1. Variable
  String nama = '';
  String kelas = '';
  String jurusan = '';
  String sekolah = '';
  String alamat = '';
  
  //2. controller
  final TextEditingController ctrlNama = TextEditingController();
  final TextEditingController ctrlKelas = TextEditingController();
  final TextEditingController ctrlJurusan = TextEditingController();
  final TextEditingController ctrlSekolah = TextEditingController();
  final TextEditingController ctrlAlamat = TextEditingController();
  
  @override
  void dispose() {
    //3. Dispose Controller
    ctrlNama.dispose();
    ctrlKelas.dispose();
    ctrlJurusan.dispose();
    ctrlSekolah.dispose();
    ctrlAlamat.dispose();
    super.dispose();

  }

  //4. fungsi kirim
  void _kirimForm(){
    if (_formkey.currentState!.validate()) {
      setState(() {
        nama = ctrlNama.text;
        kelas = ctrlKelas.text;
        jurusan = ctrlJurusan.text;
        sekolah = ctrlSekolah.text;
        alamat = ctrlAlamat.text;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Belajar Form'),),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formkey, 
          child: ListView(
            children: [
              //5. Form Field
              TextFormField(
                controller: ctrlNama,
                decoration: InputDecoration(labelText: 'Nama'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama Tidak Boleh Kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: ctrlKelas,
                decoration: InputDecoration(labelText: 'Kelas'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Kelas Tidak Boleh Kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: ctrlJurusan,
                decoration: InputDecoration(labelText: 'Jurusan'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Jurusan Tidak Boleh Kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: ctrlSekolah,
                decoration: InputDecoration(labelText: 'Sekolah'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Sekolah Tidak Boleh Kosong';
                  }
                  return null;
                },
              ),
              TextFormField(
                controller: ctrlAlamat,
                decoration: InputDecoration(labelText: 'Alamat'),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Alamat Tidak Boleh Kosong';
                  }
                  return null;
                },
              ),
              SizedBox(height: 20,),

              //6. Tombol Kirim
              ElevatedButton(
              onPressed: _kirimForm,
              child: Text('Kirim'),
              ),
              SizedBox(height: 20,),

              //7. Tampilan Data
              Text('Nama : $nama'),
              Text('Kelas : $kelas'),
              Text('Jurusan : $jurusan'),
              Text('Sekolah : $sekolah'),
              Text('Alamat : $alamat'),
            ],
          ),
        )
      )
    );
  }
}
