// notification_service.dart - Temporary disabled
class NotificationService {
  Future<void> initialize() async {
    print('Notifications service initialized (disabled)');
  }
  Future<void> initNotifications() async {
    print('Notifications disabled for now');
  }
  Future<void> showNotification({
    required int id,
    required String title,
    required String body,
  }) async {
    print('Notification would show: $title - $body');
  }
  Future<void> scheduleNotification({
    required int id,
    required String title,
    required String body,
    required DateTime scheduledDate,
  }) async {
    print('Notification would schedule: $title');
  }
  Future<void> cancelNotification(int id) async {
    print('Notification would cancel: $id');
  }
  Future<void> cancelAllNotifications() async {
    print('All notifications would be cancelled');
  }
  // Tambahkan method-method yang dipanggil di kode Anda
  Future<void> showWelcomeNotification() async {
    print('Welcome notification (disabled)');
  }
  Future<void> showDailyNotification() async {
    print('Daily notification (disabled)');
  }
  Future<void> showBeritaAddedNotification(String judul) async {
    print('Berita added notification: $judul (disabled)');
  }
  Future<void> showBeritaUpdatedNotification(String judul) async {
    print('Berita updated notification: $judul (disabled)');
  }
  Future<void> showBeritaDeletedNotification() async {
    print('Berita deleted notification (disabled)');
  }
  Future<void> showLocationNotification(String location) async {
    print('Location notification: $location (disabled)');
  }
}
