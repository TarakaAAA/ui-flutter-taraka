import 'package:flutter/material.dart';
import 'container/tutorial_container.dart';
import 'latihan/lake.dart';
import 'latihan/strawberry_pavlova.dart';
import 'scaffold/tutorial_scaffold.dart';

class MyHomePage extends StatefulWidget {
  final String nama;
  const MyHomePage({super.key, required this.nama});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.nama),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min, // rapikan tinggi kolom
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TutorialScaffold()),
                );
              },
              child: const Text("Scaffold"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TutorialContainer()),
                );
              },
              child: const Text("Container"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => PavlovaCard()),
                );
              },
              child: const Text("Strawberry Pavlova"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => TitleSection()),
                );
              },
              child: const Text("Lake"),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}