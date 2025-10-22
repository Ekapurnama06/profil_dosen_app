import 'package:flutter/material.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// ======================
// MODEL DOSEN
// ======================
class Dosen {
  final String nama;
  final String nip;
  final String email;
  final String keahlian;

  Dosen({
    required this.nama,
    required this.nip,
    required this.email,
    required this.keahlian,
  });
}

// ======================
// DATA SAMPLE DOSEN
// ======================
final List<Dosen> daftarDosen = [
  Dosen(
    nama: 'M. YUSUF, S.Kom., M..S.I',
    nip: '19880214201960020',
    email: 'yusuf@gmail.com',
    keahlian: 'Kecerdasan Buatan',
  ),
  Dosen(
    nama: 'POLMERTA, M.Kom',
    nip: '1991061510122045',
    email: 'polmetra@gmail.com',
    keahlian: 'desain aplikasi',
  ),
  Dosen(
    nama: 'DILA NURLAILA, M.Kom',
    nip: '1571015201960020',
    email: 'dila nurlaila@gmail.com',
    keahlian: 'pemrograman web',
  ),
];

// ======================
// HALAMAN 1: DAFTAR DOSEN
// ======================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Dosen'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailPage(dosen: dosen),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              elevation: 3,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                leading: const CircleAvatar(
                  child: Icon(Icons.person),
                ),
                title: Text(dosen.nama),
                subtitle: Text(dosen.keahlian),
                trailing: const Icon(Icons.arrow_forward_ios),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ======================
// HALAMAN 2: DETAIL DOSEN
// ======================
class DetailPage extends StatelessWidget {
  final Dosen dosen;

  const DetailPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(dosen.nama),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const CircleAvatar(
                radius: 60,
                child: Icon(
                  Icons.person,
                  size: 60,
                ),
              ),
              const SizedBox(height: 20),
              Text(
                dosen.nama,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 10),
              infoTile("NIP", dosen.nip),
              infoTile("Email", dosen.email),
              infoTile("Keahlian", dosen.keahlian),
            ],
          ),
        ),
      ),
    );
  }

  Widget infoTile(String title, String value) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 4),
      leading: const Icon(Icons.info_outline),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(value),
    );
  }
}
