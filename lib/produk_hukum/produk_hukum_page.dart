import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jdih_kota_batu/widgets/footer_navbar.dart';
import 'produk_hukum_controller.dart';
import 'produk_hukum_model.dart';
import 'produk_hukum_detail.dart';

class ProdukHukumPage extends StatefulWidget {
  const ProdukHukumPage({super.key});

  @override
  State<ProdukHukumPage> createState() => _ProdukHukumPageState();
}

class _ProdukHukumPageState extends State<ProdukHukumPage> {
  final controller = ProdukHukumController();
  final ScrollController scrollController = ScrollController();
  List<ProdukHukumModel> data = [];
  int currentPage = 1;
  int totalPages = 1;
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    fetchData();
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (scrollController.position.pixels >=
        scrollController.position.maxScrollExtent - 200) {
      if (!isLoading && currentPage < totalPages) {
        setState(() => currentPage++);
        fetchData();
      }
    }
  }

  Future<void> fetchData({bool reset = false}) async {
    if (isLoading) return;
    setState(() => isLoading = true);

    try {
      final result =
          await controller.fetchProduk(page: currentPage, perPage: 5);
      final newData = result['data'] as List<ProdukHukumModel>;
      final total = result['total'] as int;
      final perPage = result['perPage'] as int;

      setState(() {
        if (reset) {
          data = newData;
        } else {
          data.addAll(newData);
        }
        totalPages = (total / perPage).ceil();
      });
    } finally {
      setState(() => isLoading = false);
    }
  }

  String formatTanggal(String? tanggal) {
    if (tanggal == null) return "-";
    try {
      final date = DateTime.parse(tanggal);
      return DateFormat("dd MMM yyyy", "id_ID").format(date);
    } catch (_) {
      return tanggal;
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color appBarColor = Color(0xff0f2e3c);

    return Scaffold(
      backgroundColor: const Color(0xffF0F2F5),
      body: Column(
        children: [
          // 🔷 Tambahan warna untuk status bar (daerah kamera)
          Container(
            height: MediaQuery.of(context).padding.top,
            color: appBarColor,
          ),

          // 🔷 Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: appBarColor,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(20),
                bottomRight: Radius.circular(20),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "PRODUK HUKUM\nKOTA BATU",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Image.asset("assets/images/logo_batu.png", width: 60),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 🔷 List Produk Hukum
          Expanded(
            child: data.isEmpty && isLoading
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    controller: scrollController,
                    padding: const EdgeInsets.all(12),
                    itemCount: data.length + (isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index < data.length) {
                        final item = data[index];
                        return Container(
                          margin: const EdgeInsets.symmetric(vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.25),
                                blurRadius: 6,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(16),
                            title: Text(
                              item.judul,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                                color: Colors.black87,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            subtitle: Padding(
                              padding: const EdgeInsets.only(top: 8.0),
                              child: Text(
                                "No: ${item.nomorPeraturan ?? '-'} | Tahun: ${item.tahun ?? '-'}\n"
                                "Tanggal: ${formatTanggal(item.tanggalPenetapan)}",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      ProdukHukumDetailPage(produk: item),
                                ),
                              );
                            },
                          ),
                        );
                      } else {
                        return const Padding(
                          padding: EdgeInsets.all(16),
                          child: Center(child: CircularProgressIndicator()),
                        );
                      }
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: const FooterNavbar(currentIndex: 1),
    );
  }
}
