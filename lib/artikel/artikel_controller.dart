// artikel_controller.dart
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'artikel_model.dart';

class ArtikelController {
  final String baseUrl =
      "https://jdih-simprokum.batukota.go.id/api/produk-hukum/artikel-hukum";

  Future<List<ArtikelModel>> fetchArtikel({int page = 1}) async {
    final url = Uri.parse("$baseUrl?page=$page");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['produkHukum']['data'] ?? [];
      return list.map((e) => ArtikelModel.fromJson(e)).toList();
    } else {
      throw Exception("Gagal memuat data Artikel Hukum");
    }
  }

  Future<void> incrementView(int id) async {
    final url = Uri.parse("https://jdih-simprokum.batukota.go.id/api/view/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah view");
  }

  Future<void> incrementDownload(int id) async {
    final url =
        Uri.parse("https://jdih-simprokum.batukota.go.id/api/download/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah download");
  }
}
