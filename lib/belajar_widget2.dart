import 'package:flutter/material.dart';
import 'package:projek_1/belajar_widget3.dart';

void main() {
  runApp(const BelajarWidget2());
}
class BelajarWidget2 extends StatelessWidget {
  const BelajarWidget2({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Halaman1(),
    ); 
  }
}

class Halaman1 extends StatelessWidget {
  const Halaman1({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: Text('Halaman 1', style: TextStyle(fontSize: 50),), 
          ),
          SizedBox(height: 20,),
          Image.asset('images/wisata1.jpg', width: 200, height: 200,),
          SizedBox(height: 20,),
          ElevatedButton(onPressed: (){
            Navigator.push(
              context, 
              MaterialPageRoute(builder: (context) => BelajarWidget3(),));
          }, child: Text('Ke Hal. 2'),
        style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),),
        ],
      ),
    );
  }
}   