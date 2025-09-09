class ProdukHukumModel {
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
  final String? kategori;
  final String? lampiranDokumen;
  final String? lampiranAbstrak;
  final int viewCount;
  final int downloadCount;

  ProdukHukumModel({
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
    this.viewCount = 0,
    this.downloadCount = 0,
  });

  factory ProdukHukumModel.fromJson(Map<String, dynamic> json) {
    return ProdukHukumModel(
      id: json['id'] ?? 0,
      judul: json['judul'] ?? '-',
      nomorPeraturan: json['nomor_peraturan'],
      tahun: json['tahun']?.toString(),
      singkatan: json['singkatan'],
      tempatPenetapan: json['tempat_penetapan'],
      tanggalPenetapan: json['tanggal_penetapan'],
      subjek: json['subjek'],
      sumber: json['sumber'],
      status:
          json['status_peraturan']?['nama_status'] ?? json['keterangan_status'],
      bahasa: "Indonesia",
      lokasi: json['lokasi'],
      bidangHukum: json['bidang_hukum'],
      pemrakarsa: json['pemrakarsa'],
      kategori: json['tipe']?['tipe'],
      lampiranDokumen: json['lampiran_dokumen'],
      lampiranAbstrak: json['lampiran_abstrak'],
      viewCount: json['jumlah_dilihat'] ?? 0,
      downloadCount: json['jumlah_diunduh'] ?? 0,
    );
  }

  ProdukHukumModel copyWith({
    int? viewCount,
    int? downloadCount,
  }) {
    return ProdukHukumModel(
      id: id,
      judul: judul,
      nomorPeraturan: nomorPeraturan,
      tahun: tahun,
      singkatan: singkatan,
      tempatPenetapan: tempatPenetapan,
      tanggalPenetapan: tanggalPenetapan,
      subjek: subjek,
      sumber: sumber,
      status: status,
      bahasa: bahasa,
      lokasi: lokasi,
      bidangHukum: bidangHukum,
      pemrakarsa: pemrakarsa,
      kategori: kategori,
      lampiranDokumen: lampiranDokumen,
      lampiranAbstrak: lampiranAbstrak,
      viewCount: viewCount ?? this.viewCount,
      downloadCount: downloadCount ?? this.downloadCount,
    );
  }
}
