import 'package:flutter/material.dart';
import 'buku_model.dart';

void main() {
  runApp(perpusApp());
}

class perpusApp extends StatelessWidget {
  const perpusApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Perpustakaan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Color.fromARGB(255, 34, 114, 233),
        ),
        useMaterial3: true,
      ),
      home: halPerpus(),
    );
  }
}

class halPerpus extends StatefulWidget {
  const halPerpus({super.key});

  @override
  State<halPerpus> createState() => _HalamanPerpustakaanState();
}

class _HalamanPerpustakaanState extends State<halPerpus> {
  final _formKey = GlobalKey<FormState>();
  final List<Buku> daftarPinjam = [];

  // Controllers
  final ctrlNama = TextEditingController();
  final ctrlAlamat = TextEditingController();
  final ctrlJudul = TextEditingController();
  final ctrlPenerbit = TextEditingController();
  final ctrlTglTerbit = TextEditingController();
  final ctrlLama = TextEditingController();
  final ctrlTglKembali = TextEditingController();

  @override
  void dispose() {
    ctrlNama.dispose();
    ctrlAlamat.dispose();
    ctrlJudul.dispose();
    ctrlPenerbit.dispose();
    ctrlTglTerbit.dispose();
    ctrlLama.dispose();
    ctrlTglKembali.dispose();
    super.dispose();
  }

  void resetData() {
    ctrlNama.clear();
    ctrlAlamat.clear();
    ctrlJudul.clear();
    ctrlPenerbit.clear();
    ctrlTglTerbit.clear();
    ctrlLama.clear();
    ctrlTglKembali.clear();
  }

  void tampilForm(int? index) {
    resetData();
    if (index != null) {
      final b = daftarPinjam[index];
      ctrlNama.text = b.namaPeminjam;
      ctrlAlamat.text = b.alamatPeminjam;
      ctrlJudul.text = b.judulBuku;
      ctrlPenerbit.text = b.penerbit;
      ctrlTglTerbit.text = b.tanggalTerbit;
      ctrlLama.text = b.lamaPinjam;
      ctrlTglKembali.text = b.tanggalKembali;
    }

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(index == null ? 'Tambah Peminjaman' : 'Edit Peminjaman'),
          content: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // --- BAGIAN PEMINJAM ---
                  const Text(
                    'Data Peminjam',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 58, 98, 183),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildField(ctrlNama, 'Nama Peminjam', Icons.person),
                  _buildField(ctrlAlamat, 'Alamat', Icons.home),

                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 12),

                  // --- BAGIAN DATA BUKU ---
                  const Text(
                    'Data Buku',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 58, 98, 183),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildField(ctrlJudul, 'Judul Buku', Icons.book),
                  _buildField(ctrlPenerbit, 'Penerbit', Icons.business),
                  _buildField(
                    ctrlTglTerbit,
                    'Tanggal Terbit',
                    Icons.calendar_today,
                  ),

                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 12),

                  //bagian detail pinjam
                  const Text(
                    'Detail Peminjaman',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color.fromARGB(255, 58, 98, 183),
                    ),
                  ),
                  const SizedBox(height: 8),
                  _buildField(ctrlLama, 'Lama Pinjam (Hari)', Icons.timer),
                  _buildField(ctrlTglKembali, 'Tanggal Kembali', Icons.event),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Batal'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color.fromARGB(255, 32, 157, 240),
              ),
              onPressed: () {
                if (!_formKey.currentState!.validate()) return;
                setState(() {
                  final dataBaru = Buku(
                    namaPeminjam: ctrlNama.text,
                    alamatPeminjam: ctrlAlamat.text,
                    judulBuku: ctrlJudul.text,
                    penerbit: ctrlPenerbit.text,
                    tanggalTerbit: ctrlTglTerbit.text,
                    lamaPinjam: ctrlLama.text,
                    tanggalKembali: ctrlTglKembali.text,
                  );
                  if (index == null) {
                    daftarPinjam.add(dataBaru);
                  } else {
                    daftarPinjam[index] = dataBaru;
                  }
                });
                Navigator.pop(context);
              },
              child: const Text(
                'Simpan',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildField(TextEditingController ctrl, String label, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
        validator: (v) => v!.isEmpty ? '$label wajib diisi' : null,
      ),
    );
  }

  void hapusData(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Konfirmasi'),
        content: const Text('Yakin ingin menghapus data ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color.fromARGB(255, 221, 31, 17),
            ),
            onPressed: () {
              setState(() => daftarPinjam.removeAt(index));
              Navigator.pop(context);
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Perpustakaan Digital'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 1, 44, 136),
        foregroundColor: Colors.white,
      ),
      body: daftarPinjam.isEmpty
          ? const Center(child: Text('Belum ada data peminjaman'))
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: daftarPinjam.length,
              itemBuilder: (context, index) {
                final b = daftarPinjam[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.deepPurple.shade50, Colors.white],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepPurple.withOpacity(0.1),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // --- HEADER: Judul Buku ---
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.deepPurple,
                              child: const Icon(
                                Icons.book,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                b.judulBuku,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.edit, color: Colors.blue),
                              onPressed: () => tampilForm(index),
                            ),
                            IconButton(
                              icon: const Icon(Icons.delete, color: Colors.red),
                              onPressed: () => hapusData(index),
                            ),
                          ],
                        ),
                        const Divider(),

                        // --- DETAIL DATA BUKU ---
                        const Text(
                          'Data Buku:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        _itemDetail('Penerbit', b.penerbit),
                        _itemDetail('Tanggal Terbit', b.tanggalTerbit),

                        const SizedBox(height: 8),

                        // --- DETAIL PEMINJAM ---
                        const Text(
                          'Data Peminjam:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        _itemDetail('Nama', b.namaPeminjam),
                        _itemDetail('Alamat', b.alamatPeminjam),

                        const SizedBox(height: 8),

                        // --- DETAIL PEMINJAMAN ---
                        const Text(
                          'Detail Peminjaman:',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.deepPurple,
                          ),
                        ),
                        _itemDetail('Lama Pinjam', '${b.lamaPinjam} hari'),
                        _itemDetail('Tanggal Kembali', b.tanggalKembali),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => tampilForm(null),
        backgroundColor: const Color.fromARGB(255, 148, 198, 255),
        icon: const Icon(Icons.add),
        label: const Text('Pinjam Buku'),
      ),
    );
  }
}

// Widget bantuan untuk menampilkan baris detail
Widget _itemDetail(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 2),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(width: 110, child: Text('$label:')),
        Expanded(child: Text(value)),
      ],
    ),
  );
}
