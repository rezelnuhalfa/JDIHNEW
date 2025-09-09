import 'dart:convert';
import 'package:http/http.dart' as http;
import '../putusan/putusan_model.dart';

class PutusanController {
  final String baseUrl =
      "https://jdih-simprokum.batukota.go.id/api/produk-hukum/putusan-pengadilan";

  Future<List<PutusanModel>> fetchPutusan({int page = 1}) async {
    final url = Uri.parse("$baseUrl?page=$page");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List list = data['produkHukum']['data'] ?? [];
      return list.map((e) => PutusanModel.fromJson(e)).toList();
    } else {
      throw Exception("Gagal memuat data Putusan Pengadilan");
    }
  }
}
