import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import '../monografi/monografi_model.dart';
import '../monografi/monografi_controller.dart';

class MonografiDetailPage extends StatefulWidget {
  final MonografiModel monografi;

  const MonografiDetailPage({super.key, required this.monografi});

  @override
  State<MonografiDetailPage> createState() => _MonografiDetailPageState();
}

class _MonografiDetailPageState extends State<MonografiDetailPage> {
  final controller = MonografiController();

  Future<void> _incrementView(int id) async {
    try {
      await controller.incrementView(id);
      setState(() {
        widget.monografi.jumlahDilihat += 1;
      });
    } catch (_) {}
  }

  Future<void> _downloadFile(BuildContext context, int id, String fileUrl) async {
    try {
      await controller.incrementDownload(id);
      setState(() {
        widget.monografi.jumlahDiunduh += 1;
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

  String formatTanggal(String? tanggal) {
    if (tanggal == null) return "-";
    try {
      final date = DateTime.parse(tanggal);
      return DateFormat("dd MMMM yyyy", "id_ID").format(date);
    } catch (_) {
      return tanggal;
    }
  }

  @override
  Widget build(BuildContext context) {
    final monografi = widget.monografi;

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
              "Detail Monografi",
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
          // Metadata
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
                    monografi.judul,
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xff0f2e3c),
                    ),
                  ),
                  const SizedBox(height: 12),
                  buildInfo("Tipe Dokumen", monografi.tipeDokumen),
                  buildInfo("TEU Orang/Badan", monografi.teuOrangBadan),
                  buildInfo("Nomor Panggil", monografi.nomorPanggil),
                  buildInfo("Cetakan/Edisi", monografi.cetakanEdisi),
                  buildInfo("Tempat Terbit", monografi.tempatTerbit),
                  buildInfo("Penerbit", monografi.penerbit),
                  buildInfo("Tahun Terbit", monografi.tahunTerbit),
                  buildInfo("Deskripsi Fisik", monografi.deskripsiFisik),
                  buildInfo("Subjek", monografi.subjek),
                  buildInfo("ISBN", monografi.isbn),
                  buildInfo("Bahasa", monografi.bahasa),
                  buildInfo("Bidang Hukum", monografi.bidangHukum),
                  buildInfo("Nomor Induk Buku", monografi.nomorIndukBuku),
                  buildInfo("Lokasi", monografi.lokasi),
                  const SizedBox(height: 10),
                  Text(
                    "Dilihat: ${monografi.jumlahDilihat} | Diunduh: ${monografi.jumlahDiunduh}",
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),

          // Lampiran Dokumen
          if (monografi.lampiranDokumen != null &&
              monografi.lampiranDokumen!.isNotEmpty)
            buildLampiranCard(
              context,
              title: "Lampiran Dokumen",
              fileUrl:
                  "https://jdih-simprokum.batukota.go.id/storage/${monografi.lampiranDokumen}",
            ),

          // Lampiran Abstrak
          if (monografi.lampiranAbstrak != null &&
              monografi.lampiranAbstrak!.isNotEmpty)
            buildLampiranCard(
              context,
              title: "Lampiran Abstrak",
              fileUrl:
                  "https://jdih-simprokum.batukota.go.id/storage/${monografi.lampiranAbstrak}",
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
                    onPressed: () async {
                      await _incrementView(widget.monografi.id);
                      final uri = Uri.parse(fileUrl);
                      await launchUrl(uri, mode: LaunchMode.externalApplication);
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
                      _downloadFile(context, widget.monografi.id, fileUrl);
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
