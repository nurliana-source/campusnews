class Berita {
  int? id;
  String judul;
  String isi;
  DateTime tanggal;
  String kategori;
  double? latitude;
  double? longitude;

  Berita({
    this.id,
    required this.judul,
    required this.isi,
    required this.tanggal,
    required this.kategori,
    this.latitude,
    this.longitude,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'judul': judul,
      'isi': isi,
      'tanggal': tanggal.toIso8601String(),
      'kategori': kategori,
      'latitude': latitude,
      'longitude': longitude,
    };
  }

  factory Berita.fromMap(Map<String, dynamic> map) {
    return Berita(
      id: map['id'],
      judul: map['judul'],
      isi: map['isi'],
      tanggal: DateTime.parse(map['tanggal']),
      kategori: map['kategori'],
      latitude: map['latitude'],
      longitude: map['longitude'],
    );
  }
}