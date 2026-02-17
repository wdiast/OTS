import 'package:flutter/material.dart';
import 'package:ots/pages/layananPST_page.dart';
import 'package:ots/pages/subData_page.dart';
import '../models/indikator_model.dart';
import '../services/menu_service.dart';
// import '../pages/subdata_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // final service = MenuService();
  late Future<List<IndikatorModel>> futureIndikator;

  @override
  void initState() {
    super.initState();
    futureIndikator = fetchMenu();
    // print('Data')
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        // 1. Background Image (The bottom layer)
        SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: Image.asset(
            'assets/img/bg2.png', // Replace with your asset path
            fit: BoxFit.cover, // Ensures the image covers the entire container
          ),
        ),
        Scaffold(
          backgroundColor: const Color.fromARGB(
            255,
            255,
            255,
            255,
          ).withOpacity(0.3),
          body: SafeArea(
            child: Column(
              children: [
                // Banner
                Container(
                  width: double.infinity,
                  height: 180,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/img/IPAK.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                // Text Maklumat + tombol
                Column(
                  children: [
                    const Text(
                      textAlign: TextAlign.center,
                      "MAKLUMAT \nDAN \nSTANDAR PELAYANAN STATISTIK TERPADU",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                        shadows: <Shadow>[
                          Shadow(
                            // BlurRadius creates the soft glow effect
                            blurRadius: 15.0,
                            color: Colors.white, // Color of the glow
                            // Offset (0, 0) makes the shadow centered around the text
                            offset: Offset(0.0, 0.0),
                          ),
                          // Optional: Add a second shadow layer for a stronger glow
                          Shadow(
                            blurRadius: 5.0,
                            color: Colors.white,
                            offset: Offset(0.0, 0.0),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 10,
                        ),
                        backgroundColor: Colors.orange,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (c) => LayananPSTPage()),
                        );
                      },
                      child: const Text(
                        "KLIK DI SINI",
                        style: TextStyle(
                          color: Color.fromARGB(255, 247, 247, 247),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Expanded(
                  child: Container(
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 255, 235, 209),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFFF8C00), // Dark Orange
                          Color(0xFFFFD700), // Gold/Bright Orange-Yellow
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

                      // border: Border(top: BorderSide(color: Color(0xFF234876))),
                    ),
                    child: FutureBuilder<List<IndikatorModel>>(
                      future: futureIndikator,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        final allData = snapshot.data ?? [];
                        final data = allData.take(5).toList();
                        // if (data.nilai.isEmpty) {
                        //   return const Text("Belum ada nilai");
                        // }

                        // final nilaiTerakhir = data.nilai.last;

                        print("Data isi: ${snapshot.data}");

                        return ListView(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          children: data.map((item) {
                            // print('cek nilai: ${item.nilai.last.nilai}');
                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (c) =>
                                        SubdataPage(indikatorId: item.id),
                                  ),
                                );
                              },
                              child: Container(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 10,
                                ),
                                padding: const EdgeInsets.all(15),
                                decoration: BoxDecoration(
                                  color: Color.fromARGB(255, 255, 255, 255),
                                  borderRadius: BorderRadius.circular(15),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.2),
                                      blurRadius: 8,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 60,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: AssetImage(item.icon),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 15),
                                    Expanded(
                                      child: Text(
                                        item.nama,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      "${item.nilai.last.nilai}",
                                      style: const TextStyle(
                                        fontSize: 30,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF234876),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
