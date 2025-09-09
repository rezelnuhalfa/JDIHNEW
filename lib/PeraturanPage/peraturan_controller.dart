
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'peraturan_model.dart';

class PeraturanController {
  final String baseUrl =
      "https://jdih-simprokum.batukota.go.id/api/produk-hukum/peraturan-perundangan";

  Future<Map<String, dynamic>> fetchPeraturan({int page = 1}) async {
    final url = Uri.parse("$baseUrl?page=$page");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = json.decode(response.body);
      final List data = body['produkHukum']['data'] ?? [];
      final List<PeraturanModel> list =
          data.map((e) => PeraturanModel.fromJson(e)).toList();

      return {
        "data": list,
        "currentPage": body['produkHukum']['current_page'],
        "lastPage": body['produkHukum']['last_page'],
      };
    } else {
      throw Exception("Gagal memuat data Peraturan Perundang-undangan");
    }
  }

  /// API increment view
  Future<void> incrementView(int id) async {
    final url = Uri.parse("https://jdih-simprokum.batukota.go.id/api/view/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah view");
  }

  /// API increment download
  Future<void> incrementDownload(int id) async {
    final url =
        Uri.parse("https://jdih-simprokum.batukota.go.id/api/download/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah download");
  }
}
