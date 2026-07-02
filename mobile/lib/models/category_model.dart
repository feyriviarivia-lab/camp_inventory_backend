/// Model data kategori alat camping.
class CategoryModel {
  final int id;
  final String namaKategori;
  final String? deskripsi;
  final int? equipmentsCount;

  const CategoryModel({
    required this.id,
    required this.namaKategori,
    this.deskripsi,
    this.equipmentsCount,
  });

  /// Parse dari JSON API.
  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int,
      namaKategori: json['nama_kategori'] as String,
      deskripsi: json['deskripsi'] as String?,
      equipmentsCount: json['equipments_count'] as int?,
    );
  }

  /// Konversi ke JSON untuk request API.
  Map<String, dynamic> toJson() {
    return {
      'nama_kategori': namaKategori,
      'deskripsi': deskripsi,
    };
  }

  /// Copy dengan perubahan sebagian field.
  CategoryModel copyWith({
    int? id,
    String? namaKategori,
    String? deskripsi,
    int? equipmentsCount,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      namaKategori: namaKategori ?? this.namaKategori,
      deskripsi: deskripsi ?? this.deskripsi,
      equipmentsCount: equipmentsCount ?? this.equipmentsCount,
    );
  }
}
