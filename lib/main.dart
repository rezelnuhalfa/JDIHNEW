import 'package:flutter/material.dart';
import 'package:jdih_kota_batu/homepage/homepage.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, 
      title: 'JDIH Kota Batu',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xff0f2e3c)),
        useMaterial3: true,
      ),
      home: const HomePage(), 
    );
  }
}
