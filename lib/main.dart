import 'package:flutter/material.dart';
import '../pages/home_page.dart';
// Jika nanti pakai API nyata, uncomment berikut dan tambahkan http di pubspec.yaml
// import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Beranda',
      theme: ThemeData(
        // Palet biru - oranye
        primarySwatch: Colors.blue,
        colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue)
            .copyWith(secondary: Colors.orange),
        scaffoldBackgroundColor: Colors.white,
      ),
      home: HomePage(),
    );
  }
}