import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:google_fonts/google_fonts.dart';
import 'package:jdih_kota_batu/PeraturanPage/peraturan_page.dart';
import 'package:jdih_kota_batu/PeraturanTerbaru/peraturan_page.dart';
import 'package:jdih_kota_batu/artikel/artikel_page.dart';
import 'package:jdih_kota_batu/monografi/monografipage.dart';
import 'package:jdih_kota_batu/putusan/putusan_page.dart';
import '../produk_hukum/produk_hukum_page.dart';
import '../Widgets/footer_navbar.dart';
import '../Widgets/fitur_menu_widgets.dart';
import '../PeraturanTerbaru/peraturan_detail_page.dart';
import '../PeraturanTerbaru/peraturan_model.dart';
import '../PeraturanTerbaru/peraturan_controller.dart';


class StatistikModel {
  final int id;
  final String tipe;
  final String slug;
  final int produkHukumCount;

  StatistikModel({
    required this.id,
    required this.tipe,
    required this.slug,
    required this.produkHukumCount,
  });

  factory StatistikModel.fromJson(Map<String, dynamic> json) {
    return StatistikModel(
      id: json['id'],
      tipe: json['tipe'],
      slug: json['slug'],
      produkHukumCount: json['produk_hukum_count'],
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late Future<List<StatistikModel>> statistikFuture;
  late Future<List<PeraturanTerbaruModel>> peraturanTerbaruFuture;
  final PeraturanTerbaruController peraturanController =
      PeraturanTerbaruController();

  @override
  void initState() {
    super.initState();
    statistikFuture = fetchStatistik();
    peraturanTerbaruFuture = peraturanController.fetchPeraturan(limit: 3);
  }

  Future<List<StatistikModel>> fetchStatistik() async {
    final url =
        Uri.parse("https://jdih-simprokum.batukota.go.id/api/statistik");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['statistik'] ?? [];
      return list.map((e) => StatistikModel.fromJson(e)).toList();
    } else {
      throw Exception("Gagal memuat data statistik");
    }
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = GoogleFonts.poppinsTextTheme(Theme.of(context).textTheme);

    return Theme(
      data: Theme.of(context).copyWith(textTheme: textTheme),
      child: Scaffold(
        backgroundColor: Colors.grey[100],
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(
              16,
              16,
              16,
              MediaQuery.of(context).padding.bottom + 100,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                // ✅ Header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xff0f2e3c),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'JDIH\nKOTA BATU',
                            style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 10),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const ProdukHukumPage()),
                              );
                            },
                            style: const ButtonStyle(
                              backgroundColor: MaterialStatePropertyAll(
                                Color.fromRGBO(255, 193, 7, 1),
                              ),
                            ),
                            child: Text(
                              "Get Started",
                              style: GoogleFonts.poppins(
                                color: Colors.black,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Image.asset("assets/images/md-logo.png", height: 80),
                          const SizedBox(width: 10),
                          Image.asset("assets/images/logo_batu.png", height: 80),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // ✅ Menu Fitur
                FiturMenuWidget(
                  onTapPeraturan: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PeraturanPage()),
                    );
                  },
                  onTapArtikel: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ArtikelPage()),
                    );
                  },
                  onTapMonografi: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MonografiPage()),
                    );
                  },
                  onTapPutusan: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const PutusanPage()),
                    );
                  },
                  onTapNaskah: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const MonografiPage()),
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ✅ Statistik API
                Text(
                  'Statistik Produk Hukum',
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 12),
                FutureBuilder<List<StatistikModel>>(
                  future: statistikFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Text("Error: ${snapshot.error}");
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Text("Data tidak tersedia");
                    }

                    final data = snapshot.data!;
                    return GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: 10,
                        crossAxisSpacing: 10,
                        childAspectRatio: 1.8,
                      ),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final item = data[index];
                        return Container(
                          padding: const EdgeInsets.all(12),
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
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.bar_chart,
                                  color: Colors.blue, size: 28),
                              const SizedBox(height: 6),
                              Expanded(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.tipe,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.poppins(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                      ),
                                    ),
                                    Text(
                                      '${item.produkHukumCount} data',
                                      style: GoogleFonts.poppins(fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 24),

                // ✅ Sambutan
                Center(
                  child: Text(
                    'Sambutan',
                    style: GoogleFonts.poppins(
                      fontWeight: FontWeight.bold,
                      fontSize: 30,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            ClipRRect(
                              borderRadius:
                                  const BorderRadius.all(Radius.circular(12)),
                              child: const Image(
                                image: AssetImage("assets/images/inge.png"),
                                width: 90,
                                height: 110,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Maria Inge, S.S., S.H., M.H.",
                                    style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Kepala Bagian Hukum Setda Kota Batu",
                                    style: GoogleFonts.poppins(fontSize: 14),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          "Puji Syukur Kehadirat Tuhan YME atas terwujudnya JDIH Kota Batu yang sudah lama dinantikan oleh seluruh ASN Pemerintah Kota Batu dan Seluruh Masyarakat Kota Batu.JDIH Kota Batu yang saat ini hadir ditengah layanan publik di lingkungan Pemerintah Kota Batu semoga dapat menjawab kebutuhan informasi produk hukum yang ada di Kota Batu.Kami dari bagian hukum sedang mengupayakan untuk dapat menyediakan seluruh informasi produk hukum yang telah ditetapkan oleh Pemerintah Kota Batu berupa Perda dan Perwali. Namun untuk sementara ini, belum dapat kami penuhi secara sepenuhnya. Oleh karena itu JDIH ini tentunya masih banyak kekurangan yang harus kami perbaiki dari waktu ke waktu untuk memberikan layanan yang cepat dan mudah diakses dan tampilan yang sesuai kebutuhan masyarakat. Untuk itu mohon kritikan, saran, dan pendapat guna kesempurnaan Aplikasi JDIH Kota Batu ini.Demikian sambutan ini kami sampaikan, atas perhatian dan dukungannya kami sampaikan terima kasih",
                          style: GoogleFonts.poppins(fontSize: 14),
                          textAlign: TextAlign.justify,
                          softWrap: true,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 24),

                // ✅ Peraturan Terbaru
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Peraturan Terbaru',
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SemuaPeraturanPage()),
                        );
                      },
                      child: Text(
                        'Selengkapnya',
                        style: GoogleFonts.poppins(color: Colors.blue),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),

                FutureBuilder<List<PeraturanTerbaruModel>>(
                  future: peraturanTerbaruFuture,
                  builder: (context, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return const Center(child: CircularProgressIndicator());
                    } else if (snapshot.hasError) {
                      return Text("Error: ${snapshot.error}");
                    } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return const Text("Data peraturan terbaru tidak tersedia");
                    }

                    final list = snapshot.data!;
                    return ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = list[index];
                        return InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    PeraturanTerbaruDetailPage(peraturan: item),
                              ),
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.2),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Text(
                              item.judul,
                              style: GoogleFonts.poppins(
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: const FooterNavbar(currentIndex: 0),
      ),
    );
  }
}
