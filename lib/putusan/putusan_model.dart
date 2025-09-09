class PutusanModel {
  final int id;
  final String judul;
  final String? pemrakarsa;
  final String? nomorPutusan;
  final String? tahun;
  final String? singkatan;
  final String? tempatPeradilan;
  final String? tanggalPutusan;
  final String? sumber;
  final String? subjek;
  final String? status;
  final String? bahasa;
  final String? bidangHukum;
  final String? lokasi;
  final String? lampiranAbstrak;
  final String? lampiranDokumen;

  PutusanModel({
    required this.id,
    required this.judul,
    this.pemrakarsa,
    this.nomorPutusan,
    this.tahun,
    this.singkatan,
    this.tempatPeradilan,
    this.tanggalPutusan,
    this.sumber,
    this.subjek,
    this.status,
    this.bahasa,
    this.bidangHukum,
    this.lokasi,
    this.lampiranAbstrak,
    this.lampiranDokumen,
  });

  factory PutusanModel.fromJson(Map<String, dynamic> json) {
    return PutusanModel(
      id: json['id'],
      judul: json['judul'] ?? "",
      pemrakarsa: json['pemrakarsa'],
      nomorPutusan: json['nomor_peraturan'],
      tahun: json['tahun'],
      singkatan: json['singkatan'],
      tempatPeradilan: json['tempat_penetapan'],
      tanggalPutusan: json['tanggal_penetapan'],
      sumber: json['sumber'],
      subjek: json['subjek'],
      status: json['id_status']?.toString(),
      bahasa: json['id_bahasa']?.toString(),
      bidangHukum: json['bidang_hukum'],
      lokasi: json['lokasi'],
      lampiranAbstrak: json['lampiran_abstrak'],
      lampiranDokumen: json['lampiran_dokumen'],
    );
  }
}
