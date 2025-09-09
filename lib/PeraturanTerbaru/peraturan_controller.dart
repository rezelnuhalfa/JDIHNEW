import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:jdih_kota_batu/PeraturanTerbaru/peraturan_model.dart';

class PeraturanTerbaruController {
  final String baseUrl = "https://jdih-simprokum.batukota.go.id/api";

  /// Ambil daftar peraturan terbaru
  Future<List<PeraturanTerbaruModel>> fetchPeraturan({int? limit}) async {
    final url = Uri.parse("$baseUrl/peraturan-terbaru");
    final res = await http.get(url);

    if (res.statusCode == 200) {
      final data = json.decode(res.body);
      final List items = data['prokum'] ?? [];
      final list = items.map((e) => PeraturanTerbaruModel.fromJson(e)).toList();
      if (limit != null) {
        return list.take(limit).toList();
      }
      return list;
    } else {
      throw Exception("Gagal mengambil data peraturan terbaru");
    }
  }

  /// Tambah view count
  Future<void> incrementView(int id) async {
    final url = Uri.parse("$baseUrl/view/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah view");
  }

  /// Tambah download count
  Future<void> incrementDownload(int id) async {
    final url = Uri.parse("$baseUrl/download/$id");
    final res = await http.get(url);
    if (res.statusCode != 200) throw Exception("Gagal menambah download");
  }
}
