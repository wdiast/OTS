import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:ots/models/indikator_model.dart';

Future<IndikatorModel> fetchIndikator(int id) async {
  final response = await http.get(
    Uri.parse("http://192.168.68.119:8000/indikator/$id"),
  );

  if (response.statusCode == 200) {
    return IndikatorModel.fromJson(json.decode(response.body));
  } else {
    throw Exception("Gagal load indikator");
  }
}
