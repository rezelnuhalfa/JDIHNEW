import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../produk_hukum/produk_hukum_model.dart';
import '../search/hasilpencarianpage.dart';
import '../widgets/footer_navbar.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final keywordController = TextEditingController();
  final nomorController = TextEditingController();
  final tahunController = TextEditingController();

  String? selectedJenisDokumen;
  String? selectedBentukPeraturan;

  bool isLoading = false;

  @override
  void dispose() {
    keywordController.dispose();
    nomorController.dispose();
    tahunController.dispose();
    super.dispose();
  }

  String normalize(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'\s+'), '');

  Future<void> _search() async {
    final keyword = keywordController.text.trim();
    final nomor = nomorController.text.trim();
    final tahun = tahunController.text.trim();

    if (keyword.isEmpty &&
        nomor.isEmpty &&
        tahun.isEmpty &&
        selectedJenisDokumen == null &&
        selectedBentukPeraturan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Isi minimal satu filter pencarian")),
      );
      return;
    }

    setState(() => isLoading = true);

    try {
      final uri = Uri.parse(
          'https://jdih-simprokum.batukota.go.id/api/simprokum?per_page=200');
      final resp = await http.get(uri);

      if (resp.statusCode != 200) {
        throw Exception('Status ${resp.statusCode}');
      }

      final body = json.decode(resp.body);
      final rawList = body['draft']?['data'] as List?;
      if (rawList == null) throw Exception("Format data salah");

      final allData =
          rawList.map((e) => ProdukHukumModel.fromJson(e)).toList();

      final filtered = allData.where((item) {
        final matchKeyword = keyword.isEmpty
            ? true
            : normalize(item.judul).contains(normalize(keyword));

        final matchNomor = nomor.isEmpty
            ? true
            : (item.nomorPeraturan?.toLowerCase() == nomor.toLowerCase());

        final matchTahun = tahun.isEmpty ? true : (item.tahun == tahun);

        final matchJenis = selectedJenisDokumen == null
            ? true
            : (item.kategori?.toLowerCase() ==
                selectedJenisDokumen!.toLowerCase());

        final matchBentuk = selectedBentukPeraturan == null
            ? true
            : (item.singkatan?.toLowerCase() ==
                selectedBentukPeraturan!.toLowerCase());

        return matchKeyword &&
            matchNomor &&
            matchTahun &&
            matchJenis &&
            matchBentuk;
      }).toList();

      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => HasilPencarianPage(hasil: filtered),
          ),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    } finally {
      setState(() => isLoading = false);
    }
  }

  void _resetFilters() {
    setState(() {
      keywordController.clear();
      nomorController.clear();
      tahunController.clear();
      selectedJenisDokumen = null;
      selectedBentukPeraturan = null;
    });
  }

  @override
  Widget build(BuildContext ctx) {
    const jenisOptions = ['Peraturan', 'Keputusan', 'Instruksi'];
    const bentukOptions = ['Perda', 'Perwali', 'SE'];

    return Scaffold(
      backgroundColor: const Color(0xFFF9F9F9),
      body: Column(
        children: [
          // 🔷 SafeArea + Header
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xff0f2e3c),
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
            child: SafeArea(
              bottom: false, // biar bawah tetep bisa dipakai
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Text(
                        "PENCARIAN\nPRODUK HUKUM",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          height: 1.3, // biar rapi antar baris
                        ),
                      ),
                    ),
                    Image.asset("assets/images/logo_batu.png", width: 60),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          // 🔹 Form Filter
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  _buildTextField(keywordController, 'KATA KUNCI'),
                  const SizedBox(height: 12),
                  _buildDropdown(jenisOptions, selectedJenisDokumen,
                      'JENIS DOKUMEN', (v) {
                    setState(() => selectedJenisDokumen = v);
                  }),
                  const SizedBox(height: 12),
                  _buildDropdown(bentukOptions, selectedBentukPeraturan,
                      'BENTUK PERATURAN', (v) {
                    setState(() => selectedBentukPeraturan = v);
                  }),
                  const SizedBox(height: 12),
                  _buildTextField(nomorController, 'NOMOR'),
                  const SizedBox(height: 12),
                  _buildTextField(tahunController, 'TAHUN'),
                  const SizedBox(height: 24),

                  // 🔹 Tombol
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: isLoading ? null : _search,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFC107),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: isLoading
                              ? const CircularProgressIndicator(
                                  color: Colors.white)
                              : const Text(
                                  'CARI',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ElevatedButton(
                        onPressed: _resetFilters,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.grey.shade400,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: const Text(
                          'Reset',
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: const FooterNavbar(currentIndex: 2),
    );
  }

  Widget _buildTextField(TextEditingController ctrl, String label) => TextField(
        controller: ctrl,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
      );

  Widget _buildDropdown(List<String> items, String? value, String hint,
          void Function(String?) onChanged) =>
      DropdownButtonFormField<String>(
        value: value,
        hint: Text(hint),
        decoration: InputDecoration(
          filled: true,
          fillColor: Colors.grey.shade200,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8),
            borderSide: BorderSide.none,
          ),
        ),
        items: items
            .map((e) => DropdownMenuItem(value: e, child: Text(e)))
            .toList(),
        onChanged: onChanged,
      );
}
