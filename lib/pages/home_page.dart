import 'package:flutter/material.dart';
import '../models/movie.dart';
import '../services/data_service.dart';

class HomePage extends StatefulWidget {
  static const routeName = '/';
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final DataService _dataService = DataService();
  late Future<List<Movie>> _moviesFuture;
  List<Movie> _allMovies = [];
  List<Movie> _filteredMovies = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _moviesFuture = _dataService.loadMovies();
  }

  void _filterMovies(String query) {
    final filtered = _allMovies
        .where((m) => m.title.toLowerCase().contains(query.toLowerCase()))
        .toList();
    setState(() => _filteredMovies = filtered);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF0D0D0D),
        appBar: AppBar(
          backgroundColor: Colors.black,
          title: const Text('🎬 Movie App'),
        ),
        body: FutureBuilder<List<Movie>>(
          future: _moviesFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }

            if (_allMovies.isEmpty) {
              _allMovies = snapshot.data ?? [];
              _filteredMovies = _allMovies;
            }

            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 80),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔍 Search bar aktif
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[900],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        icon: Icon(Icons.search, color: Colors.white70),
                        hintText: 'Cari judul film...',
                        hintStyle: TextStyle(color: Colors.white54),
                        border: InputBorder.none,
                      ),
                      onChanged: _filterMovies,
                    ),
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    'Rekomendasi Terbaru',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.redAccent,
                    ),
                  ),
                  const SizedBox(height: 8),

                  // kalau hasil kosong
                  if (_filteredMovies.isEmpty)
                    Padding(
                      padding: const EdgeInsets.all(24),
                      child: Center(
                        child: Column(
                          children: const [
                            Icon(
                              Icons.search_off,
                              color: Colors.white54,
                              size: 60,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Film tidak ditemukan 😢',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else ...[
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: _filteredMovies.length,
                        itemBuilder: (context, index) {
                          final m = _filteredMovies[index];
                          return GestureDetector(
                            onTap: () => Navigator.pushNamed(
                              context,
                              '/detail',
                              arguments: m,
                            ),
                            child: Container(
                              width: 140,
                              margin: const EdgeInsets.only(right: 12),
                              decoration: BoxDecoration(
                                color: Colors.grey[900],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(12),
                                      ),
                                      child: Image.network(
                                        m.poster,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.all(6),
                                    child: Text(
                                      m.title,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 20),
                    const Text(
                      'Film Populer',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.redAccent,
                      ),
                    ),
                    const SizedBox(height: 8),

                    ListView.separated(
                      physics: const NeverScrollableScrollPhysics(),
                      shrinkWrap: true,
                      separatorBuilder: (_, __) => const SizedBox(height: 8),
                      itemCount: _filteredMovies.length,
                      itemBuilder: (context, index) {
                        final m = _filteredMovies[index];
                        return Card(
                          color: Colors.grey[900],
                          child: ListTile(
                            leading: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                m.poster,
                                width: 50,
                                fit: BoxFit.cover,
                              ),
                            ),
                            title: Text(
                              m.title,
                              style: const TextStyle(color: Colors.white),
                            ),
                            subtitle: Text(
                              '${m.genre} • ${m.year}',
                              style: const TextStyle(color: Colors.white54),
                            ),
                            trailing: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.redAccent,
                              ),
                              onPressed: () => Navigator.pushNamed(
                                context,
                                '/detail',
                                arguments: m,
                              ),
                              child: const Text('Lihat'),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ],
              ),
            );
          },
        ),

        bottomNavigationBar: BottomNavigationBar(
          backgroundColor: Colors.black,
          selectedItemColor: Colors.redAccent,
          unselectedItemColor: Colors.white70,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
            BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Daftar'),
            BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Tentang'),
          ],
          currentIndex: 0,
          onTap: (i) {
            if (i == 1) Navigator.pushNamed(context, '/list');
            if (i == 2) {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Aplikasi Movie - by Haikal')),
              );
            }
          },
        ),
      ),
    );
  }
}
