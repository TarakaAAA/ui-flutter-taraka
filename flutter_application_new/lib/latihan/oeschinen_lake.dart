import 'package:flutter/material.dart';

class OeschinenLake extends StatelessWidget {
  const OeschinenLake({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Oeschinen Lake Camping"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 800), 
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Gambar dengan height tetap untuk menghindari overflow
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(
                    "oeschinenLake.png",
                    height: 250,  // Tambahkan height untuk ukuran konsisten
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(height: 20),

                // Title + Rating
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(  // Tambahkan Expanded agar title tidak overflow
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Oeschinen Lake Campground",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            "Kandersteg, Switzerland",
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Row(
                      mainAxisSize: MainAxisSize.min,  // Batasi ukuran row rating
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 20),  // Ubah warna ke amber untuk rating
                        SizedBox(width: 4),
                        Text("41", style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    )
                  ],
                ),

                const SizedBox(height: 30),

                // Tombol aksi dengan padding untuk ruang yang lebih baik
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: const [
                      _ActionButton(icon: Icons.call, label: "CALL"),
                      _ActionButton(icon: Icons.near_me, label: "ROUTE"),
                      _ActionButton(icon: Icons.share, label: "SHARE"),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Deskripsi
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),  // Tambahkan padding horizontal untuk konsistensi
                  child: Text(
                    "Lake Oeschinen lies at the foot of the Blüemlisalp in the Bernese Alps. "
                    "Situated 1,578 meters above sea level, it is one of the larger Alpine Lakes. "
                    "A gondola ride from Kandersteg, followed by a half-hour walk through pastures "
                    "and pine forest, leads you to the lake, which warms to 20 degrees Celsius in the summer. "
                    "Activities enjoyed here include rowing, and riding the summer toboggan run.",
                    style: TextStyle(fontSize: 16, height: 1.5),
                    textAlign: TextAlign.justify,
                  ),
                ),
                const SizedBox(height: 20),  // Tambahkan spacing di akhir untuk scroll yang rapi
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ActionButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,  // Batasi ukuran kolom
      children: [
        Icon(icon, color: Colors.deepPurple, size: 30),  // Tambahkan size untuk ikon lebih besar
        const SizedBox(height: 5),
        Text(
          label, 
          style: const TextStyle(
            color: Colors.deepPurple,
            fontWeight: FontWeight.w500,  // Tambahkan weight untuk teks lebih tebal
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}