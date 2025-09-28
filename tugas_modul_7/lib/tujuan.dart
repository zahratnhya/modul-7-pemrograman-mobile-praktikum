import 'package:flutter/material.dart';

class Tujuan extends StatelessWidget {
  const Tujuan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red, // sesuai gambar
      appBar: AppBar(
        backgroundColor: Colors.red,
        elevation: 0,
        title: const Text("Ini Halaman Tujuan"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Untuk berpindah ke halaman baru, gunakan metode Navigator.push(). "
                  "Metode push() akan menambahkan Route ke dalam tumpukan Route yang dikelola oleh Navigator. "
                  "Route ini dapat dibuat secara kustom atau menggunakan MaterialPageRoute, yang memiliki animasi transisi sesuai dengan platform yang digunakan.",
              style: TextStyle(color: Colors.white, fontSize: 16),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 60),
            Center(
              child: Container(
                height: 180,
                width: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20), // sudut melengkung
                  image: const DecorationImage(
                    image: AssetImage("assets/icon/tujuan.png"),
                    fit: BoxFit.cover, // gambar penuh proporsional
                  ),

                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Untuk menutup halaman kedua dan kembali ke halaman pertama, gunakan metode Navigator.pop(). "
                  "Metode pop() akan menghapus Route saat ini dari tumpukan Route yang dikelola oleh Navigator.",
              style: TextStyle(color: Colors.white, fontSize: 14),
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text(
                  "< Kembali ke Home",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
