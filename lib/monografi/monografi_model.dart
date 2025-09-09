class MonografiModel {
  final int id;
  final String judul;
  final String? tipeDokumen;
  final String? teuOrangBadan;
  final String? nomorPanggil;
  final String? cetakanEdisi;
  final String? tempatTerbit;
  final String? penerbit;
  final String? tahunTerbit;
  final String? deskripsiFisik;
  final String? subjek;
  final String? isbn;
  final String? bahasa;
  final String? bidangHukum;
  final String? nomorIndukBuku;
  final String? lokasi;
  final String? lampiranDokumen;
  final String? lampiranAbstrak;

  // dibuat non-final agar bisa diubah
  int jumlahDilihat;
  int jumlahDiunduh;

  MonografiModel({
    required this.id,
    required this.judul,
    this.tipeDokumen,
    this.teuOrangBadan,
    this.nomorPanggil,
    this.cetakanEdisi,
    this.tempatTerbit,
    this.penerbit,
    this.tahunTerbit,
    this.deskripsiFisik,
    this.subjek,
    this.isbn,
    this.bahasa,
    this.bidangHukum,
    this.nomorIndukBuku,
    this.lokasi,
    this.lampiranDokumen,
    this.lampiranAbstrak,
    this.jumlahDilihat = 0,
    this.jumlahDiunduh = 0,
  });

  factory MonografiModel.fromJson(Map<String, dynamic> json) {
    return MonografiModel(
      id: json['id'],
      judul: json['judul'] ?? '',
      tipeDokumen: json['tipe']?['tipe'],
      teuOrangBadan: json['pemrakarsa'],
      nomorPanggil: json['nomor_panggil'],
      cetakanEdisi: json['cetakan'],
      tempatTerbit: json['tempat_penetapan'],
      penerbit: json['penerbit'],
      tahunTerbit: json['tahun'],
      deskripsiFisik: json['deskripsi'],
      subjek: json['subjek'],
      isbn: json['isbn'],
      bahasa: "Indonesia",
      bidangHukum: json['bidang_hukum'],
      nomorIndukBuku: json['nomor_induk_buku'],
      lokasi: json['lokasi'],
      lampiranDokumen: json['lampiran_dokumen'],
      lampiranAbstrak: json['lampiran_abstrak'],
      jumlahDilihat: json['jumlah_dilihat'] ?? 0,
      jumlahDiunduh: json['jumlah_diunduh'] ?? 0,
    );
  }
}
