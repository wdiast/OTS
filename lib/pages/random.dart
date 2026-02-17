import 'dart:io';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';

class LayananPage extends StatefulWidget {
  const LayananPage({super.key});

  @override
  State<LayananPage> createState() => _LayananPageState();
}

class _LayananPageState extends State<LayananPage> {
  String? selectedCategory = "Maklumat dan Standar PST";

  // Daftar kategori + gambar
  final Map<String, List<String>> imageMap = {
    "Maklumat dan Standar PST": [
      "assets/images/maklumat.png",
      "assets/images/standar_pst.png",
    ],
    "Perpustakaan": [
      "assets/images/perpus1.png",
    ],
    "Konsultasi Statistik": [
      "assets/images/konsultasi1.png",
      "assets/images/konsultasi2.png",
    ],
    "Rekomendasi Kegiatan Statistik": [
      "assets/images/rekom1.png",
    ],
  };

  // Fungsi download asset ke storage
  Future<void> downloadImage(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);

    String fileName = assetPath.split('/').last.split('.').first; // tanpa .png
    final dir = await getDownloadsDirectory(); 

    final file = File("${dir!.path}/$fileName.png");
    await file.writeAsBytes(byteData.buffer.asUint8List());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Berhasil mengunduh $fileName")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = imageMap[selectedCategory] ?? [];

    return Scaffold(
      appBar: AppBar(
        title: Text("Layanan Publik"),
        backgroundColor: Colors.orange,
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 90), 
            child: Column(
              children: [
                // Header Gradient Orange
                Container(
                  width: double.infinity,
                  height: 60,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFFFFA726),
                        Color(0xFFF57C00),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                  child: Text(
                    selectedCategory!,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                // Dropdown filter
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: DropdownButtonFormField<String>(
                    value: selectedCategory,
                    decoration: InputDecoration(
                      labelText: "Pilih Layanan",
                      border: OutlineInputBorder(),
                    ),
                    items: imageMap.keys.map((e) {
                      return DropdownMenuItem(
                        value: e,
                        child: Text(e),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCategory = value;
                      });
                    },
                  ),
                ),

                SizedBox(height: 10),

                // Carousel gambar
                if (images.isNotEmpty)
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 280,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                    ),
                    items: images.map((imgPath) {
                      return Builder(
                        builder: (_) {
                          return Column(
                            children: [
                              Expanded(
                                child: Container(
                                  margin: EdgeInsets.symmetric(horizontal: 10),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Color(0xFFFFA726),
                                        Color(0xFFF57C00),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                        color: Colors.deepOrange, width: 2),
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(12),
                                    child: Image.asset(
                                      imgPath,
                                      fit: BoxFit.contain,
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 10),

                              ElevatedButton.icon(
                                onPressed: () => downloadImage(imgPath),
                                icon: Icon(Icons.download),
                                label: Text(
                                  "Unduh ${imgPath.split('/').last.split('.').first}",
                                ),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  foregroundColor: Colors.white,
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    }).toList(),
                  ),
              ],
            ),
          ),

          // Tombol kembali mengambang
          Positioned(
            bottom: 20,
            left: 20,
            child: FloatingActionButton.extended(
              backgroundColor: Colors.orange,
              foregroundColor: Colors.white,
              onPressed: () {
                Navigator.pop(context); // kembali ke HomePage
              },
              icon: Icon(Icons.arrow_back),
              label: Text("Kembali"),
            ),
          ),
        ],
      ),
    );
  }
}
