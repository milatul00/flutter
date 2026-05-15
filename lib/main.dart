import 'package:flutter/material.dart';

// Import file dari folder lib
import 'home_screen.dart';
import 'form_screen.dart';
import 'profile_screen.dart';

void main() {
  runApp(const MyApp());
}

// Aplikasi utama
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Aplikasi Rekam Data Mahasiswa',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const MainHome(),
    );
  }
}

// Halaman utama
class MainHome extends StatefulWidget {
  const MainHome({super.key});

  @override
  State<MainHome> createState() => _MainHomeState();
}

class _MainHomeState extends State<MainHome> {
  // Index Bottom Navigation
  int _selectedIndex = 0;

  // State utama data mahasiswa
  final List<Map<String, String>> _daftarMahasiswa = [
    {
      'nama': 'Andika Pratama',
      'nim': '2021001',
      'email': 'andi@kampus.ac.id',
      'jurusan': 'Teknik Informatika',
      'telepon': '08123456789',
    },
    {
      'nama': 'Budi Santoso',
      'nim': '2021002',
      'email': 'budi@kampus.ac.id',
      'jurusan': 'Sistem Informasi',
      'telepon': '08123456788',
    },
  ];

  // Fungsi tambah mahasiswa baru
  void _tambahMahasiswa(Map<String, String> data) {
    setState(() {
      _daftarMahasiswa.add(data);

      // Setelah simpan kembali ke Home
      _selectedIndex = 0;
    });
  }

  // Fungsi navigasi
  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Daftar halaman
    final List<Widget> pages = [
      HomeScreen(
        daftarMahasiswa: _daftarMahasiswa,
      ),

      FormScreen(
        onSave: _tambahMahasiswa,
      ),

      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.edit_note),
            label: 'Daftar',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}