// peraturan_detail_page.dart
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:google_fonts/google_fonts.dart';
import 'peraturan_controller.dart';
import 'peraturan_model.dart';

class PeraturanDetailPage extends StatefulWidget {
  final PeraturanModel peraturan;

  const PeraturanDetailPage({super.key, required this.peraturan});

  @override
  State<PeraturanDetailPage> createState() => _PeraturanDetailPageState();
}

class _PeraturanDetailPageState extends State<PeraturanDetailPage> {
  final controller = PeraturanController();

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

  Future<void> _downloadFile(BuildContext context, int id, String url) async {
    try {
      await controller.incrementDownload(id);
      setState(() {
        widget.peraturan.jumlahDiunduh += 1;
      });
      await _launchURL(url);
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
    final peraturan = widget.peraturan;

    return SafeArea(
      child: Scaffold(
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
                "Detail Peraturan",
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
                  borderRadius: BorderRadius.circular(16)),
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 20),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header Judul
                    Text(
                      peraturan.judul ?? "",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const Divider(height: 20, thickness: 1),

                    buildInfo("Tipe Dokumen", peraturan.kategori),
                    buildInfo("Badan/Pengarang", peraturan.pemrakarsa),
                    buildInfo("Nomor Peraturan", peraturan.nomorPeraturan),
                    buildInfo("Jenis/Bentuk Peraturan", peraturan.kategori),
                    buildInfo("Singkatan Jenis/Bentuk", peraturan.singkatan),
                    buildInfo("Tempat Penetapan", peraturan.tempatPenetapan),
                    buildInfo("Tanggal Penetapan",
                        formatTanggal(peraturan.tanggalPenetapan)),
                    buildInfo("Sumber", peraturan.sumber),
                    buildInfo("Subjek", peraturan.subjek),
                    buildInfo("Status", peraturan.status ?? "Berlaku"),
                    buildInfo("Bahasa", peraturan.bahasa),
                    buildInfo("Lokasi", peraturan.lokasi),
                    buildInfo("Bidang Hukum", peraturan.bidangHukum),
                    const SizedBox(height: 10),
                    Text(
                      "Dilihat: ${peraturan.jumlahDilihat} | Diunduh: ${peraturan.jumlahDiunduh}",
                      style:
                          const TextStyle(fontSize: 12, color: Colors.black54),
                    ),
                  ],
                ),
              ),
            ),

            // Lampiran Dokumen
            if (peraturan.lampiranDokumen != null)
              buildLampiran(
                context,
                title: "Lampiran Dokumen",
                url:
                    "https://jdih-simprokum.batukota.go.id/storage/${peraturan.lampiranDokumen}",
                id: peraturan.id,
                color: Colors.blueAccent,
              ),

            // Lampiran Abstrak
            if (peraturan.lampiranAbstrak != null)
              buildLampiran(
                context,
                title: "Lampiran Abstrak",
                url:
                    "https://jdih-simprokum.batukota.go.id/storage/${peraturan.lampiranAbstrak}",
                id: peraturan.id,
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
                    onPressed: () async {
                      await controller.incrementView(id);
                      setState(() {
                        widget.peraturan.jumlahDilihat += 1;
                      });
                      await _launchURL(url);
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
                      _downloadFile(context, id, url);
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
            width: 180,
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
//selalu