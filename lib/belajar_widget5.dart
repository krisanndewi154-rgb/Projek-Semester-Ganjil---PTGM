import 'package:flutter/material.dart';
import 'package:projek_1/tab/computer.dart';
import 'package:projek_1/tab/headset.dart';
import 'package:projek_1/tab/radio.dart';
import 'package:projek_1/tab/smartphone.dart';

void main() {
  runApp(const Tabbar());
}


class Tabbar extends StatefulWidget {
  const Tabbar({super.key});

  @override
  State<Tabbar> createState() => _TabbarState();
}

class _TabbarState extends State<Tabbar> with SingleTickerProviderStateMixin {
  late TabController _Controller;
  @override
  void initState() {
    _Controller = new TabController(length: 4, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    _Controller.dispose();
    super.dispose();
  }

  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('DataElektronik'),
          backgroundColor: const Color.fromARGB(255, 100, 178, 241),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.computer), text: "computer"),
              Tab(icon: Icon(Icons.radio), text: "radio"),
              Tab(icon: Icon(Icons.headset), text: "headset"),
              Tab(icon: Icon(Icons.smartphone), text: "smartphone"),
            ],
            controller: _Controller,
            labelColor: const Color.fromARGB(255, 0, 0, 0),

          ),
        ),
        body: TabBarView(
          controller: _Controller,
          children: [TabComputer(), TabRadio(), TabHeadset(), TabSmartphone()],
        ),
      ),
    );
  }
}
