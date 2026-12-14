import 'package:flutter/material.dart';
import '../data/dummy_waterfalls.dart';
import '../models/waterfall.dart';
import '../services/local_storage_service.dart';
import 'detail_screen.dart';

class FavoriteScreen extends StatefulWidget {
  final VoidCallback onDataChanged;
  const FavoriteScreen({super.key, required this.onDataChanged});

  @override
  State<FavoriteScreen> createState() => _FavoriteScreenState();
}

class _FavoriteScreenState extends State<FavoriteScreen> {
  final LocalStorageService _storage = LocalStorageService();
  List<Waterfall> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final ids = await _storage.getFavoriteIds();
    if (mounted) {
      setState(() {
        _favorites = dummyWaterfalls.where((w) => ids.contains(w.id)).toList();
      });
    }
  }

  Future<void> _removeFavorite(Waterfall wf) async {
    await _storage.toggleFavorite(wf.id);
    await _loadFavorites();
    widget.onDataChanged();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Favorit',
          style: TextStyle(color: Color(0xFF0D6E4E), fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFF0D6E4E),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('SACURASAH', style: TextStyle(color: Colors.white70, fontSize: 11)),
                SizedBox(height: 4),
                Text(
                  'Destinasi Favorit',
                  style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  'Kumpulan air terjun pilihanmu',
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ListTile(
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: const CircleAvatar(
              backgroundColor: Color(0xFF0D6E4E),
              child: Icon(Icons.favorite, color: Colors.white, size: 18),
            ),
            title: Text(
              '${_favorites.length} tempat tersimpan',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Text('Siap untuk petualangan berikutnya'),
          ),
          const SizedBox(height: 14),
          if (_favorites.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(
                child: Text('Belum ada destinasi favorit yang disimpan.'),
              ),
            )
          else
            ..._favorites.map(
              (wf) => Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                child: ListTile(
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => DetailScreen(waterfall: wf)),
                    );
                    _loadFavorites();
                  },
                  leading: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(wf.imageUrl, width: 56, height: 56, fit: BoxFit.cover),
                  ),
                  title: Text(wf.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${wf.regency}, ${wf.province} • ${wf.heightMeters}m'),
                  trailing: IconButton(
                    icon: const Icon(Icons.bookmark_remove, color: Colors.redAccent),
                    onPressed: () => _removeFavorite(wf),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}