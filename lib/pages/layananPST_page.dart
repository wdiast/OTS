import 'dart:io';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/services.dart';
import 'package:path_provider/path_provider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class LayananPSTPage extends StatefulWidget {
  const LayananPSTPage({super.key});

  @override
  State<LayananPSTPage> createState() => _LayananPSTPageState();
}

class _LayananPSTPageState extends State<LayananPSTPage> {
  String selectedCategory = "Maklumat dan Standar PST";
  int currentIndex = 0;

  /// DAFTAR GAMBAR BERDASARKAN KATEGORI
  final Map<String, List<String>> gambarKategori = {
    "Maklumat dan Standar PST": [
      "assets/img/Maklumat.png",
      "assets/img/StandarPST.jpg",
    ],
    "Perpustakaan": ["assets/img/Perpustakaan.png"],
    "Konsultasi Statistik": ["assets/img/Konsultasi.png"],
    "Rekomendasi Kegiatan Statistik": ["assets/img/Rekomendasi.png"],
  };

  // Fungsi download asset ke storage
  Future<void> downloadImage(String assetPath) async {
    final byteData = await rootBundle.load(assetPath);

    String fileName = assetPath.split('/').last.split('.').first; // tanpa .png
    final dir = await getDownloadsDirectory();

    final file = File("${dir!.path}/$fileName.png");
    await file.writeAsBytes(byteData.buffer.asUint8List());

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Berhasil mengunduh $fileName")));
  }

  @override
  Widget build(BuildContext context) {
    final images = gambarKategori[selectedCategory] ?? [];
    // final CarouselController _controller = CarouselController();

    return Scaffold(
      body: Stack(
        children: <Widget>[
          SingleChildScrollView(
            padding: EdgeInsets.only(top: 20),
            child: Column(
              children: [
                // Header Gradient Orange
                Container(
                  width: double.infinity,
                  height: 120,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        // Dark Orange
                        Color(0xFFFF8C00),
                        Color(0xFFFFD700),
                        Color(0xFFFF8C00), // Gold/Bright Orange-Yellow
                      ],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(
                          0xFFFF8C00,
                        ).withOpacity(0.5), // Warna glow, sedikit transparan
                        spreadRadius:
                            5, // Seberapa jauh glow menyebar dari batas Container
                        blurRadius: 30, // Intensitas keburaman/glow
                        offset: const Offset(
                          0,
                          0,
                        ), // Posisi shadow (0,0 untuk glow merata)
                      ),
                    ],
                  ),
                  child: Text(
                    'Maklumat dan Standar PST',
                    style: TextStyle(
                      color: const Color.fromARGB(255, 255, 255, 255),
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      shadows: <Shadow>[
                        Shadow(
                          // BlurRadius creates the soft glow effect
                          blurRadius: 15.0,
                          color: const Color.fromARGB(255, 125, 124, 124), // Color of the glow
                        ),
                      ],
                    ),
                  ),
                ),

                // Dropdown filter
                Padding(
                  padding: const EdgeInsets.only(top: 30,left: 12, right: 12),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton2<String>(
                      isExpanded: true,
                      value: selectedCategory,
                      items: gambarKategori.keys.map((k) {
                        return DropdownMenuItem(
                          value: k,
                          child: Text(k, style: const TextStyle(fontSize: 16)),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedCategory = value.toString();
                        });
                      },
                      buttonStyleData: ButtonStyleData(
                        height: 48,
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.blueGrey),
                          color: const Color(0xFFFFF3CD),
                        ),
                      ),
                      dropdownStyleData: DropdownStyleData(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: const Color(0xFFFFF3CD),
                        ),
                        offset: const Offset(0, 0),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 2),

                // Carousel gambar
                if (images.isNotEmpty)
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 500,
                      enlargeCenterPage: true,
                      enableInfiniteScroll: false,
                      onPageChanged: (index, reason) => setState(() {
                        currentIndex = index;
                      }),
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
                                    color: Colors.white,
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
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Builder(
                      builder: (BuildContext builderContext) {
                        return AnimatedSmoothIndicator(
                          activeIndex: currentIndex,
                          count: images.length,
                          effect: JumpingDotEffect(dotWidth: 10, dotHeight: 10),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
