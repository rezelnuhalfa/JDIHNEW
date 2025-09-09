import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class DasarHukumPage extends StatelessWidget {
  const DasarHukumPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> dasarHukumList = [
      {
        'judul':
            'Peraturan Presiden Republik Indonesia Nomor 33 Tahun 2012 tentang Jaringan Dokumentasi dan Informasi Hukum Nasional',
        'link':
            'https://peraturan.bpk.go.id/Details/41277/perpres-no-33-tahun-2012'
      },
      {
        'judul':
            'Peraturan Menteri Hukum dan HAM Nomor 8 Tahun 2019 tentang Standar Pengelolaan Dokumen dan Informasi Hukum',
        'link':
            'https://peraturan.bpk.go.id/Details/133122/permenkumham-no-8-tahun-2019'
      },
      {
        'judul':
            'Peraturan Wali Kota Batu Nomor 30 Tahun 2020 tentang Jaringan Dokumentasi dan Informasi Hukum Kota Batu',
        'link': 'https://simprokum.batukota.go.id/detailprokum/184'
      },
      {
        'judul':
            'Keputusan Walikota Batu Nomor 52 Tahun 2024 tentang Pembentukan Tim JDIH Kota Batu',
        'link': 'https://jdih.batukota.go.id/2024/06/04/sop-jdih-kota-batu/'
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Dasar Hukum",
          style: TextStyle(
            fontFamily: 'Poppins',
            fontSize: 22,
            fontWeight: FontWeight.w600,
            color: Colors.white,
            letterSpacing: 0.5,
          ),
        ),
        backgroundColor: const Color(0xff0f2e3c),
        foregroundColor: Colors.white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20),
          ),
        ),
        toolbarHeight: 80,
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: dasarHukumList.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final item = dasarHukumList[index];
          return Card(
            elevation: 2,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['judul']!,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                WebViewPage(url: item['link']!, title: item['judul']!),
                          ),
                        );
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: Colors.blue,
                      ),
                      child: const Text("Buka Dokumen"),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class WebViewPage extends StatelessWidget {
  final String url;
  final String title;

  const WebViewPage({super.key, required this.url, required this.title});

  @override
  Widget build(BuildContext context) {
    final controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..loadRequest(Uri.parse(url));

    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            fontFamily: 'Poppins',
          ),
        ),
        backgroundColor: const Color(0xff0f2e3c),
        foregroundColor: Colors.white,
      ),
      body: WebViewWidget(controller: controller),
    );
  }
}
