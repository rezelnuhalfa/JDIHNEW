import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../putusan/putusan_model.dart';

class PutusanDetailPage extends StatelessWidget {
  final PutusanModel putusan;

  const PutusanDetailPage({super.key, required this.putusan});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail Putusan", style: GoogleFonts.poppins()),
        backgroundColor: const Color(0xff0f2e3c),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.2),
                blurRadius: 5,
                offset: const Offset(0, 2),
              )
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                putusan.judul,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 10),
              detailItem("Nomor Putusan", putusan.nomorPutusan),
              detailItem("Pemrakarsa", putusan.pemrakarsa),
              detailItem("Singkatan", putusan.singkatan),
              detailItem("Tempat Peradilan", putusan.tempatPeradilan),
              detailItem("Tanggal Putusan", putusan.tanggalPutusan),
              detailItem("Tahun", putusan.tahun),
              detailItem("Sumber", putusan.sumber),
              detailItem("Subjek", putusan.subjek),
              detailItem("Status", putusan.status),
              detailItem("Bahasa", putusan.bahasa),
              detailItem("Bidang Hukum/Perkara", putusan.bidangHukum),
              detailItem("Lokasi", putusan.lokasi),
              const SizedBox(height: 20),
              if (putusan.lampiranDokumen != null)
                ElevatedButton(
                  onPressed: () {
                  },
                  child: const Text("Lihat Dokumen"),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget detailItem(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        "$label: ${value ?? "-"}",
        style: GoogleFonts.poppins(fontSize: 14),
      ),
    );
  }
}
