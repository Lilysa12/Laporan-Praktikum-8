import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Material Widget',
      // Menggunakan tema hijau agar mirip dengan dokumentasi web Flutter
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.green), 
      debugShowCheckedModeBanner: false,
      home: const WidgetLatihan(),
    );
  }
}

class WidgetLatihan extends StatelessWidget {
  const WidgetLatihan({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog Material: Actions'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      
      // --- WIDGET 1: EXTENDED FLOATING ACTION BUTTON ---
      // Tombol melayang di pojok kanan bawah seperti di gambar
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('New task'),
      ),
      
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Identitas untuk laporan
            const Text(
              'Maulisa Elvita Sari (2311102259)', 
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
            ),
            const SizedBox(height: 40),

            // --- WIDGET 2: COMMON BUTTONS ---
            const Text('Common Buttons:', style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 15),
            
            // Tombol dengan warna solid (Make payment)
            FilledButton(
              onPressed: () {},
              child: const Text('Make payment'),
            ),
            const SizedBox(height: 15),

            // Tombol dengan garis luar
            OutlinedButton(
              onPressed: () {},
              child: const Text('Outlined Button'),
            ),
            const SizedBox(height: 40),

            // --- WIDGET 3: ICON BUTTON ---
            const Text('Icon Button:', style: TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.favorite_border),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                ),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.more_vert),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}