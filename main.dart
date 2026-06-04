import 'package:flutter/material.dart';

// 1. Titik masuk utama program Flutter
void main() {
  runApp(const MyApp());
}

// 2. Widget Utama Aplikasi (StatelessWidget)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Demo Login Flutter',
      theme: ThemeData(
        primarySwatch: Colors.indigo, // Warna tema utama
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const LoginScreen(), // Halaman pertama yang ditampilkan
      debugShowCheckedModeBanner: false, // Hilangkan banner "DEBUG" di pojok kanan atas
    );
  }
}

// 3. Halaman Login (StatefulWidget karena ada input data yang berubah)
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Controller untuk mengambil teks dari TextField
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  // Fungsi untuk menangani logika login (Percabangan if-else)
  void _prosesLogin() {
    // Ambil nilai dari text field
    String inputUser = _usernameController.text;
    String inputPass = _passwordController.text;

    // --- LOGIKA PERCABANGAN (Materi W11) ---
    // Credentials hardcoded untuk uji coba
    if (inputUser == 'admin' && inputPass == '12345') {
      // Jika BENAR: Pindah ke halaman Home dan hapus history back button
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const HomeScreen(username: inputUser)),
      );
    } else {
      // Jika SALAH: Tampilkan pesan error (SnackBar)
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username atau Password salah! Coba: admin / 12345'),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
        }
  }

  @override
  Widget build(BuildContext context) {
    // --- LAYOUT FLUTTER (Materi W12) ---
    return Scaffold(
      backgroundColor: Colors.grey.shade100, // Warna background layar
      appBar: AppBar(
        title: const Text('Aplikasi Multiplatform'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Center( // Menempatkan konten di tengah layar
        child: SingleChildScrollView( // Mencegah overflow keyboard
          padding: const EdgeInsets.all(24.0),
          child: Container(
            width: double.infinity, // Lebar mengikuti parent
            padding: const EdgeInsets.all(24.0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16), // Sudut melengkung
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            // Susunan Vertikal
            child: Column(
              mainAxisSize: MainAxisSize.min, // Mengikuti tinggi konten
              children: [
                // Icon Profil
                const Icon(Icons.account_circle, size: 80, color: Colors.indigo),
                const SizedBox(height: 16),
                const Text(
                  'Silakan Login',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 24),

                // Input Username
                TextField(
                  controller: _usernameController,
                  decoration: const InputDecoration(
                    labelText: 'Username',
                    prefixIcon: Icon(Icons.person),
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Input Password
                TextField(
                  controller: _passwordController,
                  obscureText: true, // Menyembunyikan karakter password
                  decoration: const InputDecoration(
                    labelText: 'Password',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _prosesLogin(), // Bisa login dengan tombol Enter
                ),
                const SizedBox(height: 24),

                // Tombol Login
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _prosesLogin,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'MASUK',
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                ),
                
                const SizedBox(height: 16),
                const Text(
                  'Gunakan: admin / 12345',
                  style: TextStyle(color: Colors.grey, fontSize: 12),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Penting: Hapus controller saat widget dihapus untuk mencegah memory leak
  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}

// 4. Halaman Home (Muncul setelah login berhasil)
class HomeScreen extends StatelessWidget {
  final String username;

  const HomeScreen({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: Colors.green,
        actions: [
          // Tombol Logout
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
              );
            },
          )
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 80),
            const SizedBox(height: 16),
            Text(
              'Selamat Datang, $username!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text(
              'Anda berhasil masuk ke aplikasi.',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
