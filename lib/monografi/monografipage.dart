import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'monografi_controller.dart';
import 'monografi_model.dart';
import 'monografi_detail_page.dart';

class MonografiPage extends StatefulWidget {
  const MonografiPage({super.key});

  @override
  State<MonografiPage> createState() => _MonografiPageState();
}

class _MonografiPageState extends State<MonografiPage> {
  final MonografiController _controller = MonografiController();
  late Future<List<MonografiModel>> _futureMonografi;

  @override
  void initState() {
    super.initState();
    _futureMonografi = _controller.fetchMonografi();
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Color(0xff0f2e3c), // warna status bar sama AppBar
        statusBarIconBrightness: Brightness.light, // ikon status bar putih
      ),
      child: Scaffold(
        backgroundColor: const Color(0xffF0F2F5),
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(70),
          child: Container(
            decoration: const BoxDecoration(
              color: Color(0xff0f2e3c),
              borderRadius: BorderRadius.vertical(
                bottom: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black26,
                  blurRadius: 6,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: AppBar(
              title: const Padding(
                padding: EdgeInsets.only(top: 4), // geser dikit biar pas tengah
                child: Text(
                  "Monografi Hukum",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    fontSize: 20,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              centerTitle: true,
              backgroundColor: Colors.transparent,
              elevation: 0,
              iconTheme: const IconThemeData(color: Colors.white),
            ),
          ),
        ),
        body: SafeArea(
          top: false, // biar tidak dobel padding dengan status bar
          child: FutureBuilder<List<MonografiModel>>(
            future: _futureMonografi,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snapshot.hasError) {
                return Center(
                  child: Text("Error: ${snapshot.error}"),
                );
              }
              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text("Tidak ada data monografi."));
              }

              final monografiList = snapshot.data!;
              return ListView.builder(
                padding: const EdgeInsets.all(12),
                itemCount: monografiList.length,
                itemBuilder: (context, index) {
                  final item = monografiList[index];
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
                          item.teuOrangBadan ?? "-",
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                      trailing: const Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey,
                      ),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => MonografiDetailPage(monografi: item),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
