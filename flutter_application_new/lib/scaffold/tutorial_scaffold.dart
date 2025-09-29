import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TutorialScaffold extends StatelessWidget {
  const TutorialScaffold ({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scaffold dengan Leading'),
        leading: Icon(Icons.menu),
        actions: [
          Icon(Icons.search)
        ],
      ),
      body: Column(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(context, CupertinoPageRoute(builder: (context) => TutorialScaffold()));
          }, child: const Text("Scaffold")),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: (){},
        child: Icon(Icons.add)
      ),
    );
  }
}