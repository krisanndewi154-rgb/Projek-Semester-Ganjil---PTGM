import 'package:flutter/material.dart';
void main() {
  runApp(const BelajarWidget1());
}
class BelajarWidget1 extends StatelessWidget {
  const BelajarWidget1({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Belajar Widget 1',
      home: Scaffold(
        appBar: AppBar(title: const Text('Belajar Widget 1')),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: Text(
                  'My Bojo Gwehhhh',
                  style: TextStyle(
                    fontSize: 24,
                    color: Color.fromARGB(255, 80, 72, 90),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Image.network('https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQaFeo2JgwJflQrqRRNr4oXYnfPpEhBnhdmupg1yQJD3Q&s=10'),
              SizedBox(height: 20,),
              Image.asset('images/wisata1.jpg'),
            ],
          ),
        ),
      ),
    );
  }
}
