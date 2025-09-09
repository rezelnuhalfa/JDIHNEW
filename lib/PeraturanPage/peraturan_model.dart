
class PeraturanModel {
  final int id;
  final String judul;
  final String? nomorPeraturan;
  final String? tahun;
  final String? singkatan;
  final String? tempatPenetapan;
  final String? tanggalPenetapan;
  final String? subjek;
  final String? sumber;
  final String? status;
  final String? bahasa;
  final String? lokasi;
  final String? bidangHukum;
  final String? pemrakarsa;
  final String? kategori; // Jenis/Bentuk Peraturan
  final String? lampiranDokumen;
  final String? lampiranAbstrak;

  int jumlahDilihat;
  int jumlahDiunduh;

  PeraturanModel({
    required this.id,
    required this.judul,
    this.nomorPeraturan,
    this.tahun,
    this.singkatan,
    this.tempatPenetapan,
    this.tanggalPenetapan,
    this.subjek,
    this.sumber,
    this.status,
    this.bahasa,
    this.lokasi,
    this.bidangHukum,
    this.pemrakarsa,
    this.kategori,
    this.lampiranDokumen,
    this.lampiranAbstrak,
    this.jumlahDilihat = 0,
    this.jumlahDiunduh = 0,
  });

  factory PeraturanModel.fromJson(Map<String, dynamic> json) {
    return PeraturanModel(
      id: json['id'],
      judul: json['judul'] ?? '-',
      nomorPeraturan: json['nomor_peraturan'],
      tahun: json['tahun'],
      singkatan: json['singkatan'],
      tempatPenetapan: json['tempat_penetapan'],
      tanggalPenetapan: json['tanggal_penetapan'],
      subjek: json['subjek'],
      sumber: json['sumber'],
      status: json['keterangan_status'],
      bahasa: "Indonesia",
      lokasi: json['lokasi'],
      bidangHukum: json['bidang_hukum'],
      pemrakarsa: json['pemrakarsa'],
      kategori: json['tipe']?['tipe'], // dari tipe JSON
      lampiranDokumen: json['lampiran_dokumen'],
      lampiranAbstrak: json['lampiran_abstrak'],
      jumlahDilihat: json['jumlah_dilihat'] ?? 0,
      jumlahDiunduh: json['jumlah_diunduh'] ?? 0,
    );
  }
}
