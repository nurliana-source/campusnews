import 'package:flutter/material.dart';
import 'package:campus_news_app/database/database_helper.dart';
import 'package:campus_news_app/models/berita_model.dart';
import 'package:campus_news_app/services/notification_service.dart';
import 'tambah_berita_screen.dart';
import 'detail_berita_screen.dart';
import 'maps_screen.dart';
import 'unit_kampus_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Berita> _beritaList = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();
  final NotificationService _notificationService = NotificationService();

  @override
  void initState() {
    super.initState();
    _loadBerita();
    _initializeNotifications();
  }

  Future<void> _loadBerita() async {
    final list = await _dbHelper.getAllBerita();
    setState(() {
      _beritaList = list;
    });
  }

  Future<void> _initializeNotifications() async {
    await _notificationService.showWelcomeNotification();
    await _notificationService.showDailyNotification();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.school, color: Colors.white),
            SizedBox(width: 8),
            Text(
              'UNTAG News',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
        backgroundColor: const Color(0xFF0D47A1), // Blue 900 manual
        actions: [
          IconButton(
            icon: const Icon(Icons.map, color: Colors.white),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const MapsScreen()),
              );
            },
            tooltip: 'Peta Kampus',
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: Colors.white),
            onPressed: _showFilterDialog,
            tooltip: 'Filter Berita',
          ),
        ],
      ),
      body: _beritaList.isEmpty
          ? const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.newspaper, size: 64, color: Colors.grey),
            SizedBox(height: 16),
            Text(
              'Belum ada berita',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            Text(
              'Tambahkan berita pertama Anda!',
              style: TextStyle(fontSize: 14, color: Colors.grey),
            ),
          ],
        ),
      )
          : ListView.builder(
        itemCount: _beritaList.length,
        itemBuilder: (context, index) {
          final berita = _beritaList[index];
          final categoryColor = _getCategoryColor(berita.kategori);

          return Card(
            margin: const EdgeInsets.all(8),
            elevation: 3,
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: categoryColor,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  _getCategoryIcon(berita.kategori),
                  color: Colors.white,
                  size: 24,
                ),
              ),
              title: Text(
                berita.judul,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: categoryColor.withOpacity(0.1), // SIMPLE FIX
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          berita.kategori,
                          style: TextStyle(
                            fontSize: 12,
                            color: categoryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        _formatDate(berita.tanggal),
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    berita.isi.length > 100
                        ? '${berita.isi.substring(0, 100)}...'
                        : berita.isi,
                    style: const TextStyle(fontSize: 14),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (berita.latitude != null && berita.longitude != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 14,
                            color: Colors.red,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Ada lokasi acara',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.blue[700],
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              trailing: PopupMenuButton(
                icon: const Icon(Icons.more_vert),
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 20),
                        SizedBox(width: 8),
                        Text('Edit'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Row(
                      children: [
                        Icon(Icons.delete, size: 20, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Hapus'),
                      ],
                    ),
                  ),
                ],
                onSelected: (value) {
                  if (value == 'edit') {
                    _editBerita(berita);
                  } else if (value == 'delete') {
                    _deleteBerita(berita.id!);
                  }
                },
              ),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailBeritaScreen(berita: berita),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TambahBeritaScreen(),
            ),
          );
          if (result == true) {
            _loadBerita();
            _notificationService.showBeritaAddedNotification('Berita Baru');
          }
        },
        backgroundColor: const Color(0xFF0D47A1),
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF0D47A1),
        unselectedItemColor: const Color(0xFF757575),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Unit Kampus',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.newspaper),
            label: 'Berita',
          ),
        ],
        onTap: (index) {
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const UnitKampusScreen(),
              ),
            );
          } else if (index == 2) {
            _loadBerita();
          }
        },
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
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

  IconData _getCategoryIcon(String kategori) {
    switch (kategori.toLowerCase()) {
      case 'pengumuman':
        return Icons.announcement;
      case 'acara':
        return Icons.event;
      case 'prestasi':
        return Icons.emoji_events;
      default:
        return Icons.article;
    }
  }

  void _editBerita(Berita berita) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TambahBeritaScreen(berita: berita),
      ),
    );
    if (result == true) {
      _loadBerita();
      _notificationService.showBeritaUpdatedNotification(berita.judul);
    }
  }

  Future<void> _deleteBerita(int id) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Hapus Berita'),
        content: const Text('Apakah Anda yakin ingin menghapus berita ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Hapus',
              style: TextStyle(color: Colors.red),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await _dbHelper.deleteBerita(id);
      _loadBerita();
      _notificationService.showBeritaDeletedNotification();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Berita berhasil dihapus'),
            backgroundColor: Colors.green,
          ),
        );
      }
    }
  }

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Filter Berita',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.all_inbox, color: Color(0xFF2196F3)),
              title: const Text('Semua Berita'),
              onTap: () {
                Navigator.pop(context);
                _loadBerita();
              },
            ),
            ListTile(
              leading: const Icon(Icons.announcement, color: Color(0xFF2196F3)),
              title: const Text('Pengumuman'),
              onTap: () {
                Navigator.pop(context);
                _filterByKategori('Pengumuman');
              },
            ),
            ListTile(
              leading: const Icon(Icons.event, color: Color(0xFF4CAF50)),
              title: const Text('Acara'),
              onTap: () {
                Navigator.pop(context);
                _filterByKategori('Acara');
              },
            ),
            ListTile(
              leading: const Icon(Icons.emoji_events, color: Color(0xFFFF9800)),
              title: const Text('Prestasi'),
              onTap: () {
                Navigator.pop(context);
                _filterByKategori('Prestasi');
              },
            ),
            const SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Future<void> _filterByKategori(String kategori) async {
    final list = await _dbHelper.filterByKategori(kategori);
    if (mounted) {
      setState(() {
        _beritaList = list;
      });
    }
  }
}