class NilaiModel {
  final int id;
  final int indikatorId;
  final int tahun;
  final double nilai;

  NilaiModel({
    required this.id,
    required this.indikatorId,
    required this.tahun,
    required this.nilai,
  });

  factory NilaiModel.fromJson(Map<String, dynamic> json) {
    return NilaiModel(
      id: json['id'],
      indikatorId: json['indikator_id'],
      tahun: json['tahun'],
      nilai: (json['nilai'] as num).toDouble(),
    );
  }
}

class ChildIndikatorModel {
  final int id;
  final String kode;
  final String nama;

  ChildIndikatorModel({
    required this.id,
    required this.kode,
    required this.nama,
  });

  factory ChildIndikatorModel.fromJson(Map<String, dynamic> json) {
    return ChildIndikatorModel(
      id: json['id'],
      kode: json['kode'],
      nama: json['nama'],
    );
  }
}

class IndikatorModel {
  final int id;
  final String kode;
  final String nama;
  final String? deskripsi;
  final String icon;
  final int? parentId;
  final List<ChildIndikatorModel> children;
  final List<NilaiModel> nilai;

  IndikatorModel({
    required this.id,
    required this.kode,
    required this.nama,
    this.deskripsi,
    required this.icon,
    this.parentId,
    required this.children,
    required this.nilai,
  });

  factory IndikatorModel.fromJson(Map<String, dynamic> json) {
    return IndikatorModel(
      id: json['id'],
      kode: json['kode'],
      nama: json['nama'],
      deskripsi: json['deskripsi'],
      icon: json['icon'] ?? '',
      parentId: json['parent_id'],
      children: json['children'] != null
          ? List<ChildIndikatorModel>.from(
              json['children']
                  .map((x) => ChildIndikatorModel.fromJson(x)),
            )
          : [],
      nilai: json['nilai'] != null
          ? List<NilaiModel>.from(
              json['nilai']
                  .map((x) => NilaiModel.fromJson(x)),
            )
          : [],
    );
  }
}
