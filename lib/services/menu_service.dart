import 'dart:convert';
// import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:ots/models/indikator_model.dart';

Future<List<IndikatorModel>> fetchMenu() async {
  final url = Uri.parse('http://192.168.68.119:8000/indikator/');
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final List<dynamic> data = json.decode(response.body);

    // print ('[DEBUG] Data : ${data}');

    return data
        .map((e) => IndikatorModel.fromJson(e as Map<String, dynamic>))
        .toList();
  } else {
    throw Exception('Gagal memuat data tabel');
  }
}
