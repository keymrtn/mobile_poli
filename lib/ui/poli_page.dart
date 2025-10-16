import 'package:flutter/material.dart';
import '../model/poli.dart';
import 'poli_detail.dart';
import 'poli_form.dart';
import 'sidebar.dart';

class PoliPage extends StatefulWidget {
  const PoliPage({super.key});

  @override
  State<PoliPage> createState() => _PoliPageState();
}

class _PoliPageState extends State<PoliPage> {
  final List<Poli> daftarPoli = [
    Poli(nama: "Poli Anak"),
    Poli(nama: "Poli Kandungan"),
    Poli(nama: "Poli Gigi"),
    Poli(nama: "Poli THT"),
  ];

  void _tambahPoli() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const PoliForm()),
    );

    if (result != null && result is Poli) {
      setState(() {
        daftarPoli.add(result);
      });
    }
  }

  void _ubahPoli(int index) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PoliForm(poli: daftarPoli[index]),
      ),
    );

    if (result != null && result is Poli) {
      setState(() {
        daftarPoli[index] = result;
      });
    }
  }

  void _hapusPoli(int index) {
    setState(() {
      daftarPoli.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Poli"),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: _tambahPoli,
          ),
        ],
      ),
      drawer: const Sidebar(),
      body: ListView.separated(
        itemCount: daftarPoli.length,
        separatorBuilder: (context, index) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final poli = daftarPoli[index];
          return ListTile(
            title: Text(
              poli.nama,
              style: const TextStyle(fontSize: 16),
            ),
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PoliDetail(
                    poli: poli,
                    onEdit: () => _ubahPoli(index),
                    onDelete: () => _hapusPoli(index),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
