import 'package:flutter/material.dart';

class TutorialContainer extends StatelessWidget {
  const TutorialContainer({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Container")),
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Kolom kiri
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Container tanpa decoration",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Container(
                  color: Colors.blue,
                  width: 200,
                  height: 100,
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.all(10),
                  child: const Center(
                    child: Text(
                      "Budi Luhur",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),

            // Jarak antar kolom
            const SizedBox(width: 20),

            // Kolom kanan
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Container dengan decoration",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                Container(
                  width: 200,
                  height: 100,
                  padding: const EdgeInsets.all(20),
                  margin: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.cyan,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: const [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 15,
                        offset: Offset(4, 4),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      "Budi Luhur",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}