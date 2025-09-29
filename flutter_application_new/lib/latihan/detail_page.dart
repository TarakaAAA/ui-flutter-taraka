import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  const DetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Farm House"),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(  // Tambahkan ini untuk scroll jika konten panjang
          child: Column(
            children: [
              // Image dengan height tetap untuk menghindari overflow
              Image.asset(
                "farmLembang.png",
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Container(
                margin: const EdgeInsets.only(top: 20),
                child: const Text(
                  "Farm House Lembang",
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 20),

              // Row untuk 3 ikon + text, dengan padding untuk ruang yang lebih baik
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: const [
                    Column(
                      children: [
                        Icon(Icons.calendar_today_outlined, size: 40),
                        SizedBox(height: 5),
                        Text("Open Everyday"),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.access_time, size: 40),
                        SizedBox(height: 5),
                        Text("09:00 - 20:00"),
                      ],
                    ),
                    Column(
                      children: [
                        Icon(Icons.attach_money, size: 40),
                        SizedBox(height: 5),
                        Text("Rp. 25.000"),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),
              
              // Deskripsi dengan padding dan Expanded untuk menghindari overflow
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: const Text(
                  "Berada di jalur utama Bandung–Lembang, Farm House menjadi objek wisata "
                  "yang tidak pernah sepi pengunjung. Selain karena letaknya strategis, "
                  "kawasan ini juga menghadirkan nuansa wisata khas Eropa. Semua itu "
                  "diterapkan dalam bentuk spot swafoto Instagramable.",
                  textAlign: TextAlign.justify,  // Ubah ke justify untuk teks panjang lebih rapi
                  style: TextStyle(fontSize: 16),
                ),
              ),
              const SizedBox(height: 20),  // Tambahkan spacing di akhir untuk scroll
            ],
          ),
        ),
      ),
    );
  }
}