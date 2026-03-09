import 'package:flutter/material.dart'; // Mengimpor package Flutter Material Design
import 'moviel_list_page.dart'; // Mengimpor halaman daftar film untuk navigasi setelah login

// StatefulWidget karena halaman ini memiliki state yang bisa berubah (input teks)
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState(); // Membuat state untuk LoginPage
}

class _LoginPageState extends State<LoginPage> {
  // Controller untuk mengambil nilai teks dari TextField username
  final TextEditingController _usernameController = TextEditingController();

  // Controller untuk mengambil nilai teks dari TextField password
  final TextEditingController _passwordController = TextEditingController();

  // Fungsi yang dipanggil ketika tombol Login ditekan
  void _handleLogin() {
    // Mengambil nilai dari controller dan menghapus spasi di awal/akhir
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();
    String realpass = "097";

    // Mengecek apakah username atau password kosong
    if (username == 'Faisal' && password == realpass) {
      // Menampilkan snackbar merah jika salah satu field kosong
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login gagal'),
          backgroundColor: Colors.red,
        ),
      );
    } else {
      // Menampilkan snackbar hijau jika login berhasil
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Login berhasil'),
          backgroundColor: Colors.green,
        ),
      );
      // Navigasi ke MovieListPage dan menghapus halaman login dari stack
      // sehingga user tidak bisa kembali ke login dengan tombol back
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => MovieListPage(username: username), // Mengirim username ke halaman berikutnya
        ),
      );
    }
  }

  // Membersihkan controller saat widget dihapus dari memory untuk mencegah memory leak
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Warna latar belakang halaman
      body: Center(
        child: SingleChildScrollView( // Agar konten bisa di-scroll jika keyboard muncul
          padding: const EdgeInsets.symmetric(horizontal: 32), // Padding kiri dan kanan
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, // Konten rata kiri
            children: [
              // Judul halaman
              const Text(
                'Login',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4), // Jarak vertikal 4px
              // Subjudul halaman
              const Text(
                'Welcome back to MiniLens!',
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),
              const SizedBox(height: 24), // Jarak vertikal 24px
              // TextField untuk input username
              TextField(
                controller: _usernameController, // Menghubungkan controller ke TextField
                decoration: InputDecoration(
                  hintText: 'Username', // Teks placeholder
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8), // Sudut border melengkung
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(height: 16), // Jarak antara TextField username dan password
              // TextField untuk input password
              TextField(
                controller: _passwordController, // Menghubungkan controller ke TextField
                obscureText: true, // Menyembunyikan teks yang diketik (tampil sebagai titik)
                decoration: InputDecoration(
                  hintText: 'Password', // Teks placeholder
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Tombol login dengan lebar penuh
              SizedBox(
                width: double.infinity, // Lebar tombol mengikuti lebar parent
                child: ElevatedButton(
                  onPressed: _handleLogin, // Memanggil fungsi _handleLogin saat ditekan
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300], // Warna background tombol
                    foregroundColor: Colors.black, // Warna teks tombol
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    elevation: 0, // Menghilangkan bayangan tombol
                  ),
                  child: const Text('Login'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}