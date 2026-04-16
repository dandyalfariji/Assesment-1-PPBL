import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart'; // Import Library
import 'dart:math'; // Diperlukan untuk mengatur arah ledakan

void main() => runApp(const MaterialApp(home: PerayaanApp()));

class PerayaanApp extends StatefulWidget {
  const PerayaanApp({super.key});

  @override
  State<PerayaanApp> createState() => _PerayaanAppState();
}

class _PerayaanAppState extends State<PerayaanApp> {
  // 1. ConfettiController - API utama untuk mengontrol jalannya animasi
  late ConfettiController _controllerCenter;

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan durasi tertentu
    _controllerCenter = ConfettiController(duration: const Duration(seconds: 5));
  }

  @override
  void dispose() {
    // 2. dispose() - API untuk membersihkan memori saat widget dihapus
    _controllerCenter.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Gestur-Mart Success")),
      body: Stack(
        children: [
          // Konten Utama
          Align(
            alignment: Alignment.center,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.check_circle, size: 100, color: Colors.green),
                const SizedBox(height: 20),
                const Text(
                  "Transaksi Berhasil!",
                  style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 30),
                
                // Tombol untuk memicu perayaan
                ElevatedButton(
                  onPressed: () {
                    // 3. play() - API untuk memulai ledakan confetti
                    _controllerCenter.play();
                  },
                  child: const Text("Rayakan Keberhasilan"),
                ),
                
                TextButton(
                  onPressed: () {
                    // 4. stop() - API untuk menghentikan ledakan secara paksa
                    _controllerCenter.stop();
                  },
                  child: const Text("Stop Selebrasi"),
                ),
              ],
            ),
          ),

          // 5. ConfettiWidget - Widget penampil partikel
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _controllerCenter,
              // 6. blastDirectionality - API untuk mengatur arah (Directionality.explosive berarti ke segala arah)
              blastDirectionality: BlastDirectionality.explosive,
              // 7. shouldLoop - API untuk mengatur apakah confetti berulang terus
              shouldLoop: false,
              // 8. colors - API untuk menentukan list warna partikel yang muncul
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple
              ],
              // 9. gravity - API untuk mengatur kecepatan jatuh (0.0 - 1.0)
              gravity: 0.3,
              // 10. numberOfParticles - API untuk mengatur jumlah partikel dalam satu ledakan
              numberOfParticles: 20,
              // API Bonus (tambahan): emissionFrequency
              emissionFrequency: 0.05,
            ),
          ),
        ],
      ),
    );
  }
}