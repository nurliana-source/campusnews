import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:campus_news_app/services/notification_service.dart';

class MapsScreen extends StatelessWidget {
  const MapsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final notificationService = NotificationService();
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Peta Kampus UNTAG Jakarta'),
        backgroundColor: Colors.blue[900],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.map,
              size: 100,
              color: Colors.blue,
            ),
            const SizedBox(height: 20),
            const Text(
              'Peta Kampus Universitas 17 Agustus 1945 Jakarta',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            const Text(
              'Koordinat: -6.1386, 106.8900',
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 30),
            ElevatedButton.icon(
              onPressed: () {
                notificationService.showLocationNotification(
                  'Lokasi kampus Untag Jakarta: -6.1386, 106.8900',
                );
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Notifikasi lokasi dikirim'),
                    backgroundColor: Colors.green,
                  ),
                );
              },
              icon: const Icon(Icons.notifications),
              label: const Text('KIRIM NOTIFIKASI LOKASI'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue[900],
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () async {
                const url = 'https://www.openstreetmap.org/#map=17/-6.1386/106.8900';
                if (await canLaunchUrl(Uri.parse(url))) {
                  await launchUrl(Uri.parse(url));
                }
              },
              icon: const Icon(Icons.open_in_browser),
              label: const Text('BUKA DI OPENSTREETMAP'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          notificationService.showLocationNotification(
            'Anda melihat peta kampus Untag Jakarta',
          );
        },
        backgroundColor: Colors.blue[900],
        child: const Icon(Icons.location_on, color: Colors.white),
      ),
    );
  }
}