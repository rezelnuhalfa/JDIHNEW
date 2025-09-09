import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jdih_kota_batu/PeraturanTerbaru/peraturan_controller.dart';
import 'package:jdih_kota_batu/PeraturanTerbaru/peraturan_model.dart';
import 'package:url_launcher/url_launcher.dart';

class PeraturanTerbaruDetailPage extends StatefulWidget {
  final PeraturanTerbaruModel peraturan;
  const PeraturanTerbaruDetailPage({super.key, required this.peraturan});

  @override
  State<PeraturanTerbaruDetailPage> createState() =>
      _PeraturanTerbaruDetailPageState();
}

class _PeraturanTerbaruDetailPageState
    extends State<PeraturanTerbaruDetailPage> {
  final controller = PeraturanTerbaruController();

  @override
  void initState() {
    super.initState();
    _incrementView(); // auto tambah view saat buka detail
  }

  Future<void> _incrementView() async {
    try {
      await controller.incrementView(widget.peraturan.id);
      setState(() {
        widget.peraturan.viewCount + 1;
      });
    } catch (_) {}
  }

  Future<void> _launchFile(String path, {bool addView = false}) async {
    final url = "https://jdih-simprokum.batukota.go.id/storage/$path";
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      if (addView) {
        await controller.incrementView(widget.peraturan.id);
        setState(() {
          widget.peraturan.viewCount + 1;
        });
      }
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  Future<void> _downloadFile(String path) async {
    try {
      await controller.incrementDownload(widget.peraturan.id);
      setState(() {
        widget.peraturan.downloadCount + 1;
      });
      final url = "https://jdih-simprokum.batukota.go.id/storage/$path";
      final uri = Uri.parse(url);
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

  String formatTanggal(String? tgl) {
    if (tgl == null) return "-";
    try {
      return DateFormat("dd MMMM yyyy", "id_ID").format(DateTime.parse(tgl));
    } catch (_) {
      return tgl;
    }
  }

  @override
  Widget build(BuildContext context) {
    final peraturan = widget.peraturan;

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
              peraturan.judul,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 16, color: Colors.white),
              overflow: TextOverflow.ellipsis,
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
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 20),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(peraturan.judul,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff0f2e3c))),
                  const SizedBox(height: 12),
                  buildInfo("Nomor Peraturan", peraturan.nomorPeraturan),
                  buildInfo("Tahun", peraturan.tahun),
                  buildInfo(
                      "Tanggal Penetapan", formatTanggal(peraturan.tanggalPenetapan)),
                  buildInfo("Pemrakarsa", peraturan.pemrakarsa),
                  buildInfo("Tempat Penetapan", peraturan.tempatPenetapan),
                  buildInfo("Penerbit", peraturan.penerbit),
                  buildInfo("Bidang Hukum", peraturan.bidangHukum),
                  buildInfo("Subjek", peraturan.subjek),
                  buildInfo("Lokasi", peraturan.lokasi),
                  buildInfo("Sumber", peraturan.sumber),
                  buildInfo("Deskripsi", peraturan.deskripsi),
                  buildInfo("Status", peraturan.status),
                  const SizedBox(height: 10),
                  Text(
                    "Dilihat: ${peraturan.viewCount} | Diunduh: ${peraturan.downloadCount}",
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),

          // Lampiran Dokumen
          if (peraturan.lampiranDokumen != null &&
              peraturan.lampiranDokumen!.isNotEmpty)
            buildLampiranCard(
              title: "Lampiran Dokumen",
              path: peraturan.lampiranDokumen!,
              color: Colors.blueAccent,
            ),

          // Lampiran Abstrak
          if (peraturan.lampiranAbstrak != null &&
              peraturan.lampiranAbstrak!.isNotEmpty)
            buildLampiranCard(
              title: "Lampiran Abstrak",
              path: peraturan.lampiranAbstrak!,
              color: Colors.green,
            ),
        ],
      ),
    );
  }

  Widget buildLampiranCard(
      {required String title, required String path, required Color color}) {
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
                style: const TextStyle(
                    fontSize: 15, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      _launchFile(path, addView: true);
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
                      _downloadFile(path);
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
            child: Text(title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 14)),
          ),
          Expanded(
            child: Text(value ?? "-",
                style: const TextStyle(color: Colors.black87, fontSize: 14)),
          )
        ],
      ),
    );
  }
}
