import 'package:flutter/material.dart';
import 'poli_page.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            color: Colors.blue,
            padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Admin",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  "admin@admin.com",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          // Menu Items
          ListTile(
            leading: const Icon(Icons.home, color: Colors.grey),
            title: const Text("Beranda"),
            onTap: () {
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.accessible, color: Colors.grey),
            title: const Text("Poli"),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const PoliPage()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.group, color: Colors.grey),
            title: const Text("Pegawai"),
            onTap: () {
              Navigator.pop(context);
              // Navigasi ke halaman Pegawai (belum dibuat)
            },
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.grey),
            title: const Text("Pasien"),
            onTap: () {
              Navigator.pop(context);
              // Navigasi ke halaman Pasien (belum dibuat)
            },
          ),
          ListTile(
            leading: const Icon(Icons.exit_to_app, color: Colors.grey),
            title: const Text("Keluar"),
            onTap: () {
              Navigator.pop(context);
              // Fungsi logout
            },
          ),
        ],
      ),
    );
  }
}
