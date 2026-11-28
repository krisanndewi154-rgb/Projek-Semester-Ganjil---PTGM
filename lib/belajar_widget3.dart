import 'package:flutter/material.dart';

class BelajarWidget3 extends StatelessWidget {
  const BelajarWidget3({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Halaman 2'),
      ),
      body:  Column(
        children: [
          Container(
            width: 300,
            height: 150,
            padding: EdgeInsets.all(20),
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black
            ),
            child: ListView.builder(
              itemCount: 25,
              itemBuilder:  (context, index) {
                return Container(
                  margin: EdgeInsets.all(5),
                  color: Colors.black,
                  child: ListTile(
                    leading: Icon(Icons.person),
                    title: Text('Data Siswa ke-${index+1})'),
                    subtitle: Text('Kelas XI RPL 2'),
                  ),
                );
              },
            )
          ),
          Center(
            child: ElevatedButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text('kembali')),
          ),
        ],
      ),
    );
  }
}