import 'package:flutter/material.dart';
import 'peraturan_controller.dart';
import 'peraturan_model.dart';
import 'peraturan_detail_page.dart';

class PeraturanPage extends StatefulWidget {
  const PeraturanPage({super.key});

  @override
  State<PeraturanPage> createState() => _PeraturanPageState();
}

class _PeraturanPageState extends State<PeraturanPage> {
  final PeraturanController _controller = PeraturanController();

  int currentPage = 1;
  int lastPage = 1;
  List<PeraturanModel> peraturanList = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData(page: currentPage);
  }

  Future<void> _loadData({int page = 1}) async {
    setState(() => isLoading = true);
    try {
      final result = await _controller.fetchPeraturan(page: page);
      setState(() {
        currentPage = result["currentPage"];
        lastPage = result["lastPage"];
        peraturanList = result["data"];
      });
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color appBarColor = Color(0xff0f2e3c);

    return Scaffold(
      backgroundColor: const Color(0xffF0F2F5),
      body: Column(
        children: [
          // 🔷 Custom AppBar dengan tombol back
          Container(
            decoration: const BoxDecoration(
              color: appBarColor,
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
            child: SafeArea(
              bottom: false, // hanya bagian atas
              child: Container(
                height: 60,
                alignment: Alignment.center,
                child: Row(
                  children: [
                    // Tombol Back
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () {
                        Navigator.pop(context);
                      },
                    ),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text(
                        "Peraturan Perundang-undangan",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 20,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 16),
                  ],
                ),
              ),
            ),
          ),

          // 🔷 Body
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    children: [
                      Expanded(
                        child: ListView.builder(
                          padding: const EdgeInsets.all(12),
                          itemCount: peraturanList.length,
                          itemBuilder: (context, index) {
                            final item = peraturanList[index];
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
                                    "No: ${item.nomorPeraturan ?? '-'} | Tahun: ${item.tahun ?? '-'}",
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
                                      builder: (_) =>
                                          PeraturanDetailPage(peraturan: item),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),

                      // 🔷 Pagination
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 12, horizontal: 16),
                        color: Colors.white,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ElevatedButton(
                              onPressed: currentPage > 1
                                  ? () => _loadData(page: currentPage - 1)
                                  : null,
                              child: const Text("Previous"),
                            ),
                            Text("Halaman $currentPage dari $lastPage"),
                            ElevatedButton(
                              onPressed: currentPage < lastPage
                                  ? () => _loadData(page: currentPage + 1)
                                  : null,
                              child: const Text("Next"),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}
