import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'produk_hukum_model.dart';
import 'produk_hukum_controller.dart';

class ProdukHukumDetailPage extends StatefulWidget {
  final ProdukHukumModel produk;

  const ProdukHukumDetailPage({super.key, required this.produk});

  @override
  State<ProdukHukumDetailPage> createState() => _ProdukHukumDetailPageState();
}

class _ProdukHukumDetailPageState extends State<ProdukHukumDetailPage> {
  final controller = ProdukHukumController();

  @override
  void initState() {
    super.initState();
    controller.incrementView(widget.produk.id);
  }

  String formatTanggal(String? tanggal) {
    if (tanggal == null) return "-";
    try {
      final date = DateTime.parse(tanggal);
      return DateFormat("dd MMMM yyyy", "id_ID").format(date);
    } catch (_) {
      return tanggal;
    }
  }

  Future<void> _launchURL(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw "Tidak bisa membuka $url";
    }
  }

  Future<void> _downloadFile(BuildContext context, int id) async {
    try {
      await controller.incrementDownload(id);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Download berhasil dimulai")),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Gagal mendownload dokumen")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final produk = widget.produk;

    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xffF0F2F5),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xff0f2e3c),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: AppBar(
              title: Text(
                produk.judul,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  fontSize: 18,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              centerTitle: false,
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      produk.judul,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff0f2e3c),
                      ),
                    ),
                    const SizedBox(height: 12),
                    buildInfo("Tipe Dokumen", produk.kategori),
                    buildInfo("Nomor Peraturan", produk.nomorPeraturan),
                    buildInfo("Tahun", produk.tahun),
                    buildInfo("Singkatan", produk.singkatan),
                    buildInfo("Tempat Penetapan", produk.tempatPenetapan),
                    buildInfo("Tanggal Penetapan",
                        formatTanggal(produk.tanggalPenetapan)),
                    buildInfo("Sumber", produk.sumber),
                    buildInfo("Subjek", produk.subjek),
                    buildInfo("Status", produk.status ?? "Berlaku"),
                    buildInfo("Bahasa", produk.bahasa),
                    buildInfo("Lokasi", produk.lokasi),
                    buildInfo("Bidang Hukum", produk.bidangHukum),
                    buildInfo("Pemrakarsa", produk.pemrakarsa),
                    const SizedBox(height: 10),
                    Text(
                      "Dilihat: ${produk.viewCount} | Diunduh: ${produk.downloadCount}",
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            // Lampiran Dokumen
            if (produk.lampiranDokumen != null)
              buildLampiran(
                context,
                title: "Lampiran Dokumen",
                url:
                    "https://jdih-simprokum.batukota.go.id/storage/${produk.lampiranDokumen}",
                id: produk.id,
                color: Colors.blueAccent,
              ),

            // Lampiran Abstrak
            if (produk.lampiranAbstrak != null)
              buildLampiran(
                context,
                title: "Lampiran Abstrak",
                url:
                    "https://jdih-simprokum.batukota.go.id/storage/${produk.lampiranAbstrak}",
                id: produk.id,
                color: Colors.green,
              ),
          ],
        ),
      ),
    );
  }

  Widget buildLampiran(BuildContext context,
      {required String title,
      required String url,
      required int id,
      required Color color}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style:
                    const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _launchURL(url);
                    },
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Lihat"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: color,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _downloadFile(context, id);
                    },
                    icon: const Icon(Icons.download),
                    label: const Text("Download"),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildInfo(String title, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 150,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
            ),
          ),
          Expanded(
            child: Text(
              value ?? "-",
              style: const TextStyle(color: Colors.black87, fontSize: 14),
            ),
          )
        ],
      ),
    );
  }
}
