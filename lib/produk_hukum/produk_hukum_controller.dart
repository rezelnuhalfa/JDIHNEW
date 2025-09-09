import 'dart:convert';
import 'package:http/http.dart' as http;
import 'produk_hukum_model.dart';

class ProdukHukumController {
  Future<Map<String, dynamic>> fetchProduk({int page = 1, int perPage = 10}) async {
    final url = Uri.parse(
        'https://jdih-simprokum.batukota.go.id/api/simprokum?page=$page&per_page=$perPage');

    final response = await http.get(url);

    if (response.statusCode == 200) {
      final body = json.decode(response.body);

      if (body['draft'] == null) {
        throw Exception("Format API tidak sesuai: ${response.body}");
      }

      final List data = body['draft']['data'];
      final int total = body['draft']['total'];
      final int perPage = body['draft']['per_page'];

      return {
        'data': data.map((e) => ProdukHukumModel.fromJson(e)).toList(),
        'total': total,
        'perPage': perPage,
      };
    } else {
      throw Exception("Gagal memuat data produk hukum (${response.statusCode})");
    }
  }

  Future<void> incrementView(int id) async {
    final url = Uri.parse("https://jdih-simprokum.batukota.go.id/api/view/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah view");
  }

  Future<void> incrementDownload(int id) async {
    final url = Uri.parse("https://jdih-simprokum.batukota.go.id/api/download/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah download");
  }
}
