import 'package:flutter/material.dart';
import '../models/waterfall.dart';
import '../services/local_storage_service.dart';
import 'note_form_screen.dart';

class DetailScreen extends StatefulWidget {
  final Waterfall waterfall;
  const DetailScreen({super.key, required this.waterfall});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  final LocalStorageService _storage = LocalStorageService();
  bool _isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    final ids = await _storage.getFavoriteIds();
    if (mounted) {
      setState(() => _isFavorite = ids.contains(widget.waterfall.id));
    }
  }

  Future<void> _toggleFavorite() async {
    final status = await _storage.toggleFavorite(widget.waterfall.id);
    if (!mounted) return;
    setState(() => _isFavorite = status);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          status ? 'Disimpan ke Favorit' : 'Dihapus dari Favorit',
        ),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final wf = widget.waterfall;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Air Terjun'),
        actions: [
          IconButton(
            icon: Icon(
              _isFavorite ? Icons.bookmark : Icons.bookmark_border,
              color: const Color(0xFF0D6E4E),
            ),
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: Image.network(
              wf.imageUrl,
              height: 220,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 220,
                color: Colors.grey.shade300,
                child: const Icon(Icons.landscape, size: 60),
              ),
            ),
          ),
          const SizedBox(height: 14),
          // Kartu Informasi Utama
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF0D6E4E),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ISTILAH LOKAL: ${wf.localTerm.toUpperCase()}',
                  style: const TextStyle(color: Colors.white70, fontSize: 11),
                ),
                const SizedBox(height: 4),
                Text(
                  wf.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.white70, size: 16),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        wf.fullAddress,
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _badge('${wf.heightMeters}m (${wf.heightNote})'),
                    _badge('${wf.elevationMdpl} mdpl'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          // Tiga Indikator Medan & Akses
          Row(
            children: [
              _infoBox('Aksesibilitas', wf.accessibility, Icons.hiking),
              const SizedBox(width: 8),
              _infoBox('Karakter Medan', wf.terrainCharacteristic, Icons.terrain),
              const SizedBox(width: 8),
              _infoBox('Estimasi Trek', wf.estimatedTrek, Icons.timer_outlined),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Deskripsi Destinasi',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(wf.description, style: const TextStyle(height: 1.5)),
          const SizedBox(height: 16),
          const Text(
            'Fasilitas Pendukung',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: wf.facilities
                .map((f) => Chip(
                      label: Text(f),
                      backgroundColor: Colors.white,
                    ))
                .toList(),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton.icon(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFF0D6E4E),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => NoteFormScreen(initialWaterfall: wf),
                ),
              );
            },
            icon: const Icon(Icons.edit_note),
            label: const Text('Catat Perjalanan'),
          ),
        ),
      ),
    );
  }

  Widget _badge(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.18),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _infoBox(String title, String value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          children: [
            Icon(icon, color: const Color(0xFF0D6E4E)),
            const SizedBox(height: 6),
            Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
            const SizedBox(height: 2),
            Text(
              value,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Color(0xFF0D6E4E),
              ),
            ),
          ],
        ),
      ),
    );
  }
}