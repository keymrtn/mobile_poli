import 'package:flutter/material.dart';
import 'ui/poli_page.dart';

void main() {
  runApp(const KlinikApp());
}

class KlinikApp extends StatelessWidget {
  const KlinikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Klinik App',
      debugShowCheckedModeBanner: false,
      home: const PoliPage(),
    );
  }
}
