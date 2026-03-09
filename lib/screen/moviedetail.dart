import 'package:flutter/material.dart'; // Mengimpor package Flutter Material Design
import '../models/movie_model.dart'; // Mengimpor model film
import 'package:url_launcher/url_launcher.dart';

// StatelessWidget karena tidak ada state yang berubah di halaman ini
class MovieDetailPage extends StatelessWidget {
  final MovieModel movie; // Menerima data film dari halaman sebelumnya
  const MovieDetailPage({super.key, required this.movie});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0, // Menghilangkan bayangan AppBar
        // Tombol back untuk kembali ke halaman daftar film
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context), // Kembali ke halaman sebelumnya
        ),
        title: const Text(
          'Movie Details',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        centerTitle: true, // Judul AppBar di tengah
      ),
      // SingleChildScrollView agar konten bisa di-scroll jika melebihi layar
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster film dengan lebar penuh layar
            SizedBox(
              width: double.infinity, // Lebar mengikuti layar
              height: 280, // Tinggi poster
              child: Image.network(
                movie.imgUrl, // URL gambar poster
                fit: BoxFit.cover, // Gambar mengisi area tanpa distorsi
                errorBuilder: (_, __, ___) => Container(
                  // Tampilan fallback jika gambar gagal dimuat
                  color: Colors.grey[300],
                  child: const Icon(Icons.movie, size: 80, color: Colors.grey),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(16), // Padding konten teks
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Judul film beserta tahun rilis
                  Text(
                    '${movie.title} (${movie.year})',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Nama sutradara film
                  Text(
                    'Directed by ${movie.director}',
                    style: const TextStyle(
                      fontSize: 13,
                      color: Colors.grey,
                      fontStyle: FontStyle.italic, // Teks miring untuk sutradara
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Sinopsis film
                  Text(
                    movie.synopsis,
                    style: const TextStyle(fontSize: 13, height: 1.5), // height untuk jarak antar baris
                  ),
                  const SizedBox(height: 16),
                  // Genre film dengan label bold menggunakan RichText
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: Colors.black),
                      children: [
                        const TextSpan(
                          text: 'Genre: ',
                          style: TextStyle(fontWeight: FontWeight.bold), // Label bold
                        ),
                        TextSpan(text: movie.genre), // Nilai genre
                      ],
                    ),
                  ),
                  const SizedBox(height: 6),
                  // Daftar pemeran film dengan label bold menggunakan RichText
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(fontSize: 13, color: Colors.black),
                      children: [
                        const TextSpan(
                          text: 'Casts: ',
                          style: TextStyle(fontWeight: FontWeight.bold), // Label bold
                        ),
                        TextSpan(text: movie.casts.join(', ')), // Menggabungkan list pemeran dengan koma
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  // Rating film dengan ikon bintang
                  Row(
                    children: [
                      const Icon(Icons.star, color: Colors.amber, size: 22), // Ikon bintang kuning
                      const SizedBox(width: 6),
                      Text(
                        'Rated ${movie.rating}/10',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () async {
                        final Uri url = Uri.parse(movie.movieUrl);
                        if (await canLaunchUrl(url)) {
                          await launchUrl(url);
                        }
                      },
                      icon: const Icon(Icons.open_in_new),
                      label: const Text("Open in Wikipedia #kepo sama fiturnya, ai dikit bang maap"),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        elevation: 2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}