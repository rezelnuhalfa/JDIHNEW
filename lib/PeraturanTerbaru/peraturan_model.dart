class PeraturanTerbaruModel {
  final int id;
  final String judul;
  final String? nomorPeraturan;
  final String? tahun;
  final String? tanggalPenetapan;
  final String? pemrakarsa;
  final String? tempatPenetapan;
  final String? penerbit;
  final String? deskripsi;
  final String? subjek;
  final String? sumber;
  final String? lokasi;
  final String? bidangHukum;
  final String? lampiranDokumen;
  final String? lampiranAbstrak;
  final String? penandatangan;
  final int viewCount;
  final int downloadCount;
  final String? status;

  PeraturanTerbaruModel({
    required this.id,
    required this.judul,
    this.nomorPeraturan,
    this.tahun,
    this.tanggalPenetapan,
    this.pemrakarsa,
    this.tempatPenetapan,
    this.penerbit,
    this.deskripsi,
    this.subjek,
    this.sumber,
    this.lokasi,
    this.bidangHukum,
    this.lampiranDokumen,
    this.lampiranAbstrak,
    this.penandatangan,
    this.viewCount = 0,
    this.downloadCount = 0,
    this.status,
  });

  factory PeraturanTerbaruModel.fromJson(Map<String, dynamic> json) {
    return PeraturanTerbaruModel(
      id: json['id'] ?? 0,
      judul: json['judul'] ?? '',
      nomorPeraturan: json['nomor_peraturan'],
      tahun: json['tahun']?.toString(),
      tanggalPenetapan: json['tanggal_penetapan'],
      pemrakarsa: json['pemrakarsa'],
      tempatPenetapan: json['tempat_penetapan'],
      penerbit: json['penerbit'],
      deskripsi: json['deskripsi'],
      subjek: json['subjek'],
      sumber: json['sumber'],
      lokasi: json['lokasi'],
      bidangHukum: json['bidang_hukum'],
      lampiranDokumen: json['lampiran_dokumen'],
      lampiranAbstrak: json['lampiran_abstrak'],
      penandatangan: json['penandatangan'],
      viewCount: json['jumlah_dilihat'] ?? 0,
      downloadCount: json['jumlah_diunduh'] ?? 0,
      status: json['keterangan_status'] ?? json['id_status']?.toString(),
    );
  }
}
