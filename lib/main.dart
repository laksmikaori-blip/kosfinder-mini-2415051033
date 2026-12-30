import 'package:flutter/material.dart';

void main() {
  runApp(const KosFinderApp());
}

class KosFinderApp extends StatelessWidget {
  const KosFinderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'KosFinder Mini',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const KosListPage(),
    );
  }
}

class Kos {
  const Kos({
    required this.name,
    required this.location,
    required this.monthlyPrice,
  });

  final String name;
  final String location;
  final int monthlyPrice;
}

const List<Kos> sampleKos = [
  Kos(name: 'Kos Melati', location: 'Sleman, Yogyakarta', monthlyPrice: 750000),
  Kos(
    name: 'Pondok Damai',
    location: 'Lowokwaru, Malang',
    monthlyPrice: 900000,
  ),
  Kos(name: 'Kos Kenanga', location: 'Coblong, Bandung', monthlyPrice: 1100000),
  Kos(
    name: 'Griya Mahasiswa',
    location: 'Tembalang, Semarang',
    monthlyPrice: 850000,
  ),
  Kos(
    name: 'Kos Anggrek',
    location: 'Sukolilo, Surabaya',
    monthlyPrice: 1000000,
  ),
  Kos(name: 'Paviliun Asri', location: 'Depok, Sleman', monthlyPrice: 650000),
];

class KosListPage extends StatelessWidget {
  const KosListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: sampleKos.length,
        itemBuilder: (context, index) {
          final kos = sampleKos[index];

          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(kos.name, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 8),
                  Text(kos.location),
                  const SizedBox(height: 8),
                  Text(
                    'Rp ${kos.monthlyPrice} / bulan',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
