import 'package:flutter/material.dart';

class StrawberryPavlova extends StatelessWidget {
  const StrawberryPavlova({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Strawberry Pavlova"),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(  // Tambahkan untuk scroll jika konten panjang
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Gambar resep (asumsi asset ada)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  "strawberryPavlova.png",  // Pastikan asset ini dideklarasikan di pubspec.yaml
                  height: 250,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 20),

              // Judul
              const Text(
                "Strawberry Pavlova",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 10),

              // Deskripsi
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),  // Padding untuk teks panjang
                child: Text(
                  "Pavlova is a meringue-based dessert named after the Russian "
                  "ballerina Anna Pavlova. Pavlova features a crisp crust and "
                  "soft, light inside, topped with fruit and whipped cream.",
                  style: TextStyle(fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 20),

              // Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                      const Icon(Icons.star, color: Colors.amber, size: 24),
                      Icon(Icons.star, color: Color.fromRGBO(255, 193, 7, 0.4), size: 24),
                    ],
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    "170 Reviews",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Prep, Cook, Feeds dengan padding untuk ruang yang lebih baik
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    _InfoCard(
                      icon: Icons.kitchen,
                      label1: "PREP:",
                      label2: "25 min",
                    ),
                    _InfoCard(
                      icon: Icons.timer,
                      label1: "COOK:",
                      label2: "1 hr",
                    ),
                    _InfoCard(
                      icon: Icons.restaurant,
                      label1: "FEEDS:",
                      label2: "4-6",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),  // Spacing di akhir untuk scroll yang rapi
            ],
          ),
        ),
      ),
    );
  }
}

// Widget helper untuk Info Card agar kode lebih reusable dan rapi
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label1;
  final String label2;

  const _InfoCard({
    required this.icon,
    required this.label1,
    required this.label2,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.green, size: 30),
        const SizedBox(height: 5),
        Text(
          label1,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        Text(
          label2,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// Jika file sebelumnya memiliki widget lain, biarkan tetap.
// Berikut adalah implementasi minimal dan benar dari PavlovaCard yang
// menghindari "Methods can't be invoked in constant expressions".
class PavlovaCard extends StatelessWidget {
  const PavlovaCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Strawberry Pavlova')),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // contoh gambar placeholder
                SizedBox(
                  height: 150,
                  child: Image.network(
                    'https://picsum.photos/400/200',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Strawberry Pavlova',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color.fromRGBO(0, 0, 0, 0.87),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'A delightful dessert with strawberries and cream.',
                  style: TextStyle(
                    color: Color.fromRGBO(0, 0, 0, 0.6),
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: () => Navigator.of(context).maybePop(),
                  child: const Text('Back'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}