// artikel_detail_page.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import '../artikel/artikel_model.dart';
import '../artikel/artikel_controller.dart';

class ArtikelDetailPage extends StatefulWidget {
  final ArtikelModel artikel;

  const ArtikelDetailPage({super.key, required this.artikel});

  @override
  State<ArtikelDetailPage> createState() => _ArtikelDetailPageState();
}

class _ArtikelDetailPageState extends State<ArtikelDetailPage> {
  final controller = ArtikelController();

  Future<void> _openFile(BuildContext context, int id, String fileUrl) async {
    try {
      await controller.incrementView(id);
      setState(() {
        widget.artikel.viewCount += 1;
      });

      final uri = Uri.parse(fileUrl);
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal membuka dokumen")),
      );
    }
  }

  Future<void> _downloadFile(
      BuildContext context, int id, String fileUrl) async {
    try {
      await controller.incrementDownload(id);
      setState(() {
        widget.artikel.downloadCount += 1;
      });

      final uri = Uri.parse(fileUrl);
      await launchUrl(uri, mode: LaunchMode.externalApplication);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Download berhasil dimulai")),
      );
    } catch (_) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal mendownload dokumen")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final artikel = widget.artikel;

    return Scaffold(
      backgroundColor: const Color(0xffF0F2F5),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(70),
        child: Container(
          decoration: const BoxDecoration(
            color: Color(0xff0f2e3c),
            borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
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
              "Detail Artikel",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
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
              borderRadius: BorderRadius.circular(16),
            ),
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    artikel.judul,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff0f2e3c),
                    ),
                  ),
                  const SizedBox(height: 12),
                  buildInfo("Tipe Dokumen", "Artikel Hukum"),
                  buildInfo("Judul", artikel.judul),
                  buildInfo("Teu Orang/Badan", artikel.pemrakarsa),
                  buildInfo("Tempat Terbit", artikel.tempatTerbit),
                  buildInfo("Tahun Terbit", artikel.tahun),
                  buildInfo("Sumber", artikel.sumber),
                  buildInfo("Subjek", artikel.subjek),
                  buildInfo("Bahasa", artikel.bahasa),
                  buildInfo("Bidang Hukum", artikel.bidangHukum),
                  buildInfo("Lokasi", artikel.lokasi),
                  const SizedBox(height: 10),
                  Text(
                    "Dilihat: ${artikel.viewCount} | Diunduh: ${artikel.downloadCount}",
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
          if (artikel.lampiranDokumen != null)
            buildLampiranCard(
              context,
              title: "Lampiran Dokumen",
              fileUrl:
                  "https://jdih-simprokum.batukota.go.id/storage/${artikel.lampiranDokumen}",
            ),
          if (artikel.lampiranAbstrak != null)
            buildLampiranCard(
              context,
              title: "Lampiran Abstrak",
              fileUrl:
                  "https://jdih-simprokum.batukota.go.id/storage/${artikel.lampiranAbstrak}",
            ),
        ],
      ),
    );
  }

  Widget buildLampiranCard(BuildContext context,
      {required String title, required String fileUrl}) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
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
                      _openFile(context, widget.artikel.id, fileUrl);
                    },
                    icon: const Icon(Icons.picture_as_pdf),
                    label: const Text("Lihat"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      _downloadFile(context, widget.artikel.id, fileUrl);
                    },
                    icon: const Icon(Icons.download),
                    label: const Text("Download"),
                    style: OutlinedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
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
            width: 160,
            child: Text(
              title,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value ?? "-",
              style: GoogleFonts.poppins(
                color: Colors.black87,
                fontSize: 14,
              ),
            ),
          )
        ],
      ),
    );
  }
}
