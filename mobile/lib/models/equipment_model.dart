import 'category_model.dart';

/// Model data alat camping.
class EquipmentModel {
  final int id;
  final int categoryId;
  final String kodeAlat;
  final String namaAlat;
  final String? merek;
  final int stok;
  final double hargaSewa;
  final String? lokasi;
  final DateTime? tanggalMasuk;
  final String? kondisi;
  final String status;
  final String? deskripsi;
  final CategoryModel? category;

  const EquipmentModel({
    required this.id,
    required this.categoryId,
    required this.kodeAlat,
    required this.namaAlat,
    this.merek,
    required this.stok,
    required this.hargaSewa,
    this.lokasi,
    this.tanggalMasuk,
    this.kondisi,
    required this.status,
    this.deskripsi,
    this.category,
  });

  /// Parse dari JSON API.
  factory EquipmentModel.fromJson(Map<String, dynamic> json) {
    return EquipmentModel(
      id: json['id'] as int,
      categoryId: json['category_id'] as int,
      kodeAlat: json['kode_alat'] as String,
      namaAlat: json['nama_alat'] as String,
      merek: json['merek'] as String?,
      stok: json['stok'] as int,
      hargaSewa: (json['harga_sewa'] as num).toDouble(),
      lokasi: json['lokasi'] as String?,
      tanggalMasuk: json['tanggal_masuk'] != null
          ? DateTime.tryParse(json['tanggal_masuk'] as String)
          : null,
      kondisi: json['kondisi'] as String?,
      status: json['status'] as String,
      deskripsi: json['deskripsi'] as String?,
      category: json['category'] != null
          ? CategoryModel.fromJson(json['category'] as Map<String, dynamic>)
          : null,
    );
  }

  /// Konversi ke JSON untuk request API.
  Map<String, dynamic> toJson() {
    return {
      'category_id': categoryId,
      'kode_alat': kodeAlat,
      'nama_alat': namaAlat,
      'merek': merek,
      'stok': stok,
      'harga_sewa': hargaSewa,
      'lokasi': lokasi,
      'tanggal_masuk': tanggalMasuk?.toIso8601String().split('T').first,
      'kondisi': kondisi,
      'status': status,
      'deskripsi': deskripsi,
    };
  }

  /// Nama kategori dari relasi atau fallback.
  String get categoryName => category?.namaKategori ?? '-';
}
