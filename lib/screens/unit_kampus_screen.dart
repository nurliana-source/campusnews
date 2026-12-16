import 'package:flutter/material.dart';
import 'package:campus_news_app/database/database_helper.dart';
import 'maps_screen.dart';

class UnitKampusScreen extends StatefulWidget {
  const UnitKampusScreen({super.key});

  @override
  State<UnitKampusScreen> createState() => _UnitKampusScreenState();
}

class _UnitKampusScreenState extends State<UnitKampusScreen> {
  List<Map<String, dynamic>> _unitList = [];
  final DatabaseHelper _dbHelper = DatabaseHelper();
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUnitKampus();
  }

  Future<void> _loadUnitKampus() async {
    setState(() => _isLoading = true);
    final list = await _dbHelper.getAllUnit();
    setState(() {
      _unitList = list;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Unit Kampus Untag Jakarta'),
        backgroundColor: const Color(0xFF0D47A1), // Blue 900 manual
      ),
      body: _isLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Colors.blue,
        ),
      )
          : RefreshIndicator(
        onRefresh: _loadUnitKampus,
        child: GridView.builder(
          padding: const EdgeInsets.all(16),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.85,
          ),
          itemCount: _unitList.length,
          itemBuilder: (context, index) {
            final unit = _unitList[index];
            return _buildUnitCard(unit, context);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MapsScreen(),
            ),
          );
        },
        backgroundColor: const Color(0xFF0D47A1),
        child: const Icon(Icons.map, color: Colors.white),
      ),
    );
  }

  Widget _buildUnitCard(Map<String, dynamic> unit, BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const MapsScreen(),
            ),
          );
        },
        onLongPress: () => _showUnitDetail(context, unit),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header dengan warna berbeda
            Container(
              height: 100,
              decoration: BoxDecoration(
                color: _getUnitColor(unit['nama']),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(12),
                  topRight: Radius.circular(12),
                ),
              ),
              child: Center(
                child: Icon(
                  _getUnitIcon(unit['nama']),
                  size: 48,
                  color: Colors.white,
                ),
              ),
            ),
            // Konten
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      unit['nama'],
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                    if (unit['deskripsi'] != null)
                      Expanded(
                        child: Text(
                          unit['deskripsi'],
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    const SizedBox(height: 8),
                    if (unit['latitude'] != null && unit['longitude'] != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.blue.withOpacity(0.2), // SIMPLE FIX: pakai .withOpacity
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 12,
                              color: Colors.blue,
                            ),
                            SizedBox(width: 4),
                            Text(
                              'Lokasi tersedia',
                              style: TextStyle(
                                fontSize: 10,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color _getUnitColor(String nama) {
    if (nama.contains('Rektorat')) return Colors.red;
    if (nama.contains('Fakultas')) return Colors.blue;
    if (nama.contains('Perpustakaan')) return Colors.green;
    if (nama.contains('Laboratorium')) return Colors.purple;
    if (nama.contains('Gedung')) return Colors.orange;
    if (nama.contains('UKM')) return Colors.teal;
    if (nama.contains('Kantin')) return Colors.brown;
    return Colors.grey;
  }

  IconData _getUnitIcon(String nama) {
    if (nama.contains('Rektorat')) return Icons.account_balance;
    if (nama.contains('Fakultas')) return Icons.school;
    if (nama.contains('Perpustakaan')) return Icons.library_books;
    if (nama.contains('Laboratorium')) return Icons.computer;
    if (nama.contains('Gedung')) return Icons.business;
    if (nama.contains('UKM')) return Icons.sports_soccer;
    if (nama.contains('Kantin')) return Icons.restaurant;
    return Icons.business;
  }

  void _showUnitDetail(BuildContext context, Map<String, dynamic> unit) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey[300],
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Icon(
                    _getUnitIcon(unit['nama']),
                    color: _getUnitColor(unit['nama']),
                    size: 32,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      unit['nama'],
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              if (unit['deskripsi'] != null)
                Text(
                  unit['deskripsi'],
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const MapsScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.map),
                  label: const Text('LIHAT DI PETA'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF0D47A1),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[200],
                    foregroundColor: Colors.grey[800],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text('TUTUP'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}