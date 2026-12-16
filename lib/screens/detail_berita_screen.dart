import 'package:flutter/material.dart';
import 'package:campus_news_app/models/berita_model.dart';
import 'package:intl/intl.dart';
import 'maps_screen.dart';

class DetailBeritaScreen extends StatelessWidget {
  final Berita berita;

  const DetailBeritaScreen({super.key, required this.berita});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Berita'),
        backgroundColor: const Color(0xFF0D47A1),
        actions: [
          IconButton(
            icon: const Icon(Icons.share, color: Colors.white),
            onPressed: () => _shareBerita(context),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header dengan judul
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2FD), // Blue 50 manual
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: _getCategoryColor(berita.kategori),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          berita.kategori,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Text(
                        DateFormat('dd MMMM yyyy').format(berita.tanggal),
                        style: const TextStyle(
                          color: Colors.grey,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    berita.judul,
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Divider(color: Colors.grey),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Konten berita
            const Text(
              'Isi Berita:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              berita.isi,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),

            // Lokasi jika ada
            if (berita.latitude != null && berita.longitude != null) ...[
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F5F5), // Grey 100 manual
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.location_on, color: Colors.red, size: 24),
                        SizedBox(width: 8),
                        Text(
                          'Lokasi Acara',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Acara ini akan diselenggarakan di lokasi berikut:',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF616161), // Grey 700
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Latitude: ${berita.latitude!.toStringAsFixed(6)}',
                      style: const TextStyle(fontSize: 14),
                    ),
                    Text(
                      'Longitude: ${berita.longitude!.toStringAsFixed(6)}',
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const MapsScreen(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.map, size: 20),
                        label: const Text('LIHAT DI PETA'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF0D47A1), // Blue 900
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],

            // Info tambahan
            const SizedBox(height: 32),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5F5F5), // Grey 100 manual
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Informasi:',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    '• Berita ini diterbitkan oleh admin Untag Jakarta\n'
                        '• Untuk informasi lebih lanjut, hubungi bagian informasi\n'
                        '• Pastikan untuk selalu update berita terbaru',
                    style: TextStyle(fontSize: 14, color: Color(0xFF757575)), // Grey 600
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _shareBerita(context),
        backgroundColor: const Color(0xFF0D47A1),
        child: const Icon(Icons.share, color: Colors.white),
      ),
    );
  }

  Color _getCategoryColor(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'pengumuman':
        return const Color(0xFF2196F3); // Blue 500
      case 'acara':
        return const Color(0xFF4CAF50); // Green 500
      case 'prestasi':
        return const Color(0xFFFF9800); // Orange 500
      default:
        return const Color(0xFF9C27B0); // Purple 500
    }
  }

  void _shareBerita(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Berita telah dibagikan'),
        backgroundColor: const Color(0xFF0D47A1),
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
  }
}