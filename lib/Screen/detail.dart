import 'package:flutter/material.dart';
import 'package:pertemuan5/Model/menu.dart';

class DetailPage extends StatelessWidget {
  final Produk produk;
  final int index;

  const DetailPage({super.key, required this.produk, required this.index});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        iconTheme: const IconThemeData(
          color: Colors.white, // ← ini membuat panah back jadi putih
        ),
        title: Text(produk.nama[index], style: TextStyle(color: Colors.white)),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.purple, Colors.pinkAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Animation pada gambar
            Hero(
              tag: 'gambar${index}',
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(20),
                  bottomRight: Radius.circular(20),
                ),
                child: Image.network(
                  produk.gambar[index],
                  width: double.infinity,
                  height: 300,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            // Isi detail
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    produk.nama[index],
                    style: const TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      Icon(Icons.star, color: Colors.pinkAccent, size: 22),
                      Icon(Icons.star, color: Colors.pinkAccent, size: 22),
                      Icon(Icons.star, color: Colors.pinkAccent, size: 22),
                      Icon(Icons.star_half, color: Colors.pinkAccent, size: 22),
                      Icon(
                        Icons.star_border,
                        color: Colors.pinkAccent,
                        size: 22,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    produk.deskripsi[index],
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontSize: 16,
                      height: 1.5,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              'Anda melihat detail ${produk.nama[index]}',
                            ),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      icon: const Icon(Icons.shopping_cart),
                      label: const Text('Lihat Produk'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent[400],
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 12,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
