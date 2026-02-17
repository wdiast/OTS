import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/indikator_model.dart';
import '../services/indikator_service.dart';

final dummyData = [
  {'tahun': '2020', 'nilai': 70.1},
  {'tahun': '2021', 'nilai': 70.4},
  {'tahun': '2022', 'nilai': 70.8},
  {'tahun': '2023', 'nilai': 71.1},
  {'tahun': '2024', 'nilai': 71.5},
];

class SubdataPage extends StatefulWidget {
  final int indikatorId;

  const SubdataPage({super.key, required this.indikatorId});

  @override
  State<SubdataPage> createState() => _SubdataPageState();
}

class _SubdataPageState extends State<SubdataPage> {
  bool showChart = false;
  late Future<IndikatorModel> futureIndikatorNilai;

  @override
  void initState() {
    super.initState();
    futureIndikatorNilai = fetchIndikator(widget.indikatorId);
    // print('Data')
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      backgroundColor: Colors.transparent,

      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset("assets/img/bg3.png", fit: BoxFit.cover),
          ),
          FutureBuilder<IndikatorModel>(
            future: futureIndikatorNilai,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return const Center(child: Text("Gagal load data"));
              }

              final indikator = snapshot.data!;
              return Column(
                children: [
                  // HEADER ----------------------------------------------------------
                  Container(
                    width: double.infinity,
                    // height: double.infinity,
                    padding: const EdgeInsets.fromLTRB(20, 60, 20, 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          indikator.nama,
                          // widget.indikatorId,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          "Deskripsi : \n${indikator.deskripsi}",
                          style: TextStyle(fontSize: 14, color: Colors.white),
                        ),

                        const SizedBox(height: 20),

                        // INDIKATOR TURUNAN
                        if (indikator.children.isNotEmpty) ...[
                          const Text(
                            "Indikator Turunan:",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),

                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            children: indikator.children.map((child) {
                              return GestureDetector(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          SubdataPage(indikatorId: child.id),
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    child.nama,
                                    style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ],
                      ],
                    ),
                  ),

                  // BODY ------------------------------------------------------------
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(top: 0),
                      padding: const EdgeInsets.all(20),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                      ),
                      child: Column(
                        children: [
                          // TOGGLE BUTTON -------------------------------------------
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                GestureDetector(
                                  onTap: () =>
                                      setState(() => showChart = false),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 30,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: !showChart
                                          ? const Color(0xFFB5933A)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                    child: Text(
                                      "Tabel",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: !showChart
                                            ? Colors.white
                                            : Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () => setState(() => showChart = true),
                                  child: AnimatedContainer(
                                    duration: const Duration(milliseconds: 200),
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 30,
                                      vertical: 10,
                                    ),
                                    decoration: BoxDecoration(
                                      color: showChart
                                          ? const Color(0xFFB5933A)
                                          : Colors.transparent,
                                      borderRadius: BorderRadius.circular(40),
                                    ),
                                    child: Text(
                                      "Grafik",
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: showChart
                                            ? Colors.white
                                            : Colors.grey[700],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 20),

                          // CONTENT -------------------------------------------------
                          Expanded(
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              child: showChart
                                  ? _buildChartView(indikator.nilai)
                                  : _buildTableView(indikator.nilai),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // TABLE VIEW -------------------------------------------------------------
  Widget _buildTableView(List nilaiData) {
    return Container(
      alignment: Alignment.topCenter,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black, width: 1),
      ),
      child: Table(
        border: TableBorder.all(color: Colors.black, width: 1),
        children: [
          // Header
          TableRow(
            decoration: const BoxDecoration(color: Colors.lightBlueAccent),
            children: const [
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Tahun', style: TextStyle(color: Colors.black)),
              ),
              Padding(
                padding: EdgeInsets.all(8.0),
                child: Text('Nilai', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
          // Rows
          for (var row in nilaiData)
            TableRow(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(row.tahun.toString()),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(row.nilai.toString()),
                ),
              ],
            ),
        ],
      ),
    );
  }

  // CHART VIEW ------------------------------------------------------------
  Widget _buildChartView(List nilaiData) {
    final sortedData = [...nilaiData]
      ..sort((a, b) => a.tahun.compareTo(b.tahun));

    final values = sortedData.map((e) => e.nilai).toList();

    double minY = values.reduce((a, b) => a < b ? a : b);
    double maxY = values.reduce((a, b) => a > b ? a : b);

    double range = maxY - minY;

    // 🔥 Tentukan interval otomatis
    double interval;

    if (range <= 0) {
      interval = (range / 5).roundToDouble();
    } else if (range <= 10) {
      interval = 1;
    } else if (range <= 100) {
      interval = 10;
    } else {
      interval = (range / 5).roundToDouble();
    }

    // Biar grafik ga nempel atas bawah
    minY -= interval;
    maxY += interval;

    return LineChart(
      LineChartData(
        minY: minY,
        maxY: maxY,
        borderData: FlBorderData(
          show: true,
          border: const Border(
            left: BorderSide(color: Colors.black, width: 1),
            bottom: BorderSide(color: Colors.black, width: 1),
            right: BorderSide(color: Colors.transparent),
            top: BorderSide(color: Colors.transparent),
          ),
        ),
        titlesData: FlTitlesData(
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),

          // Axis bawah (tahun)
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              interval: 1,
              getTitlesWidget: (value, meta) {
                int index = value.toInt();
                if (index < 0 || index >= sortedData.length) {
                  return const SizedBox();
                }
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    sortedData[index].tahun.toString(),
                    style: const TextStyle(fontSize: 12),
                  ),
                );
              },
            ),
          ),

          // Axis kiri (nilai)
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 40,
              interval: interval,
              getTitlesWidget: (value, meta) {
                return Text(
                  value.toStringAsFixed(0),
                  style: const TextStyle(fontSize: 12),
                );
              },
            ),
          ),
        ),
        gridData: FlGridData(show: true),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            color: Colors.orange,
            barWidth: 4,
            spots: [
              for (int i = 0; i < sortedData.length; i++)
                FlSpot(i.toDouble(), sortedData[i].nilai),
            ],
          ),
        ],
      ),
    );
  }
}
