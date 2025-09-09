import 'dart:convert';
import 'package:http/http.dart' as http;
import 'monografi_model.dart';

class MonografiController {
  final String baseUrl =
      "https://jdih-simprokum.batukota.go.id/api/produk-hukum/monografi-hukum";

  Future<List<MonografiModel>> fetchMonografi({int page = 1}) async {
    final url = Uri.parse("$baseUrl?page=$page");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final Map<String, dynamic> body = json.decode(response.body);
      final List data = body['produkHukum']['data'] ?? [];
      return data.map((e) => MonografiModel.fromJson(e)).toList();
    } else {
      throw Exception("Gagal memuat data Monografi Hukum");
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
