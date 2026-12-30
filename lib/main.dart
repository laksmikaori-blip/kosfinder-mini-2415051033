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

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  String _searchQuery = '';
  final Set<String> _favoriteNames = {};

  List<Kos> get _filteredKos {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) {
      return sampleKos;
    }

    return sampleKos
        .where((kos) => kos.name.toLowerCase().contains(query))
        .toList();
  }

  void _toggleFavorite(Kos kos) {
    setState(() {
      if (!_favoriteNames.add(kos.name)) {
        _favoriteNames.remove(kos.name);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final kosList = _filteredKos;

    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: TextField(
              decoration: const InputDecoration(
                labelText: 'Cari nama kos',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
          ),
          Expanded(
            child: kosList.isEmpty
                ? const Center(child: Text('Kos tidak ditemukan.'))
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: kosList.length,
                    itemBuilder: (context, index) {
                      final kos = kosList[index];
                      final isFavorite = _favoriteNames.contains(kos.name);

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      kos.name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleLarge,
                                    ),
                                    const SizedBox(height: 8),
                                    Text(kos.location),
                                    const SizedBox(height: 8),
                                    Text(
                                      'Rp ${kos.monthlyPrice} / bulan',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium,
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: isFavorite
                                    ? 'Hapus dari favorit'
                                    : 'Tambah ke favorit',
                                onPressed: () => _toggleFavorite(kos),
                                icon: Icon(
                                  isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: isFavorite ? Colors.red : null,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
