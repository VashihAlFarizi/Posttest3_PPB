import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import '../auth.dart';

class HalamanPembayaran extends StatelessWidget {
  final String lokasi;
  const HalamanPembayaran({super.key, required this.lokasi});

  void _konfirmasiPembayaran(BuildContext context) {
    showCupertinoDialog(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: const Text("Konfirmasi Pembayaran"),
        content: Text("Bayar untuk lokasi:\n$lokasi"),
        actions: [
          CupertinoDialogAction(
            child: const Text("Tidak"),
            onPressed: () => Navigator.of(ctx).pop(),
          ),
          CupertinoDialogAction(
            isDefaultAction: true,
            child: const Text("Ya"),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Pembayaran Berhasil!")),
              );
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final plat = SimpleAuth.plat ?? "-";
    return Scaffold(
      appBar: AppBar(title: const Text("Informasi Pembayaran")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    const Icon(
                      Icons.receipt_long,
                      size: 36,
                      color: Colors.blueGrey,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            lokasi,
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Nomor Kendaraan: $plat",
                            style: const TextStyle(fontSize: 14),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Lokasi Parkir: $lokasi",
                            style: const TextStyle(fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const Text(
              "Tarif Mobil",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("Jam Pertama : IDR 3.000"),
            const Text("Jam Berikutnya : IDR 2.000"),
            const SizedBox(height: 20),
            const Text(
              "Tarif Motor",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text("Jam Pertama : IDR 2.000"),
            const Text("Jam Berikutnya : IDR 1.000"),
            const SizedBox(height: 30),
            const Text(
              "Rating Lokasi",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Row(
              children: List.generate(
                5,
                (index) =>
                    const Icon(Icons.star, color: Colors.amber, size: 30),
              ),
            ),
            const Spacer(),
            Center(
              child: ElevatedButton(
                onPressed: () => _konfirmasiPembayaran(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "Bayar",
                  style: TextStyle(fontSize: 16, color: Colors.black),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
