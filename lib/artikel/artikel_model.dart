// artikel_model.dart
class ArtikelModel {
  final int id;
  final String judul;
  final String? pemrakarsa; // teu orang/badan
  final String? tahun;
  final String? tempatTerbit;
  final String? sumber;
  final String? subjek;
  final String? bahasa;
  final String? bidangHukum;
  final String? lokasi;
  final String? lampiranAbstrak;
  final String? lampiranDokumen;

  int viewCount;
  int downloadCount;

  ArtikelModel({
    required this.id,
    required this.judul,
    this.pemrakarsa,
    this.tahun,
    this.tempatTerbit,
    this.sumber,
    this.subjek,
    this.bahasa,
    this.bidangHukum,
    this.lokasi,
    this.lampiranAbstrak,
    this.lampiranDokumen,
    this.viewCount = 0,
    this.downloadCount = 0,
  });

  factory ArtikelModel.fromJson(Map<String, dynamic> json) {
    return ArtikelModel(
      id: json['id'],
      judul: json['judul'] ?? "",
      pemrakarsa: json['pemrakarsa'], // teu orang/badan
      tahun: json['tahun'],
      tempatTerbit: json['tempat_penetapan'], // tempat terbit
      sumber: json['sumber'],
      subjek: json['subjek'],
      bahasa: "Indonesia", // fix jadi label bahasa
      bidangHukum: json['bidang_hukum'],
      lokasi: json['lokasi'],
      lampiranAbstrak: json['lampiran_abstrak'],
      lampiranDokumen: json['lampiran_dokumen'],
      viewCount: json['jumlah_dilihat'] ?? 0,
      downloadCount: json['jumlah_diunduh'] ?? 0,
    );
  }
}
