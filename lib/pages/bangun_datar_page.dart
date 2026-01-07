import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:ro_blog/bloc/bangun_datar_bloc.dart';

class BangunDatarPage extends StatelessWidget {
  BangunDatarPage({super.key});

  final TextEditingController panjangCtrl = TextEditingController();
  final TextEditingController lebarCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Hitung Persegi Panjang")),
      body: Padding(
        padding: const EdgeInsets.all(8),
        child: Column(
          children: [
            // INPUT
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: panjangCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Panjang",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: lebarCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(
                      hintText: "Lebar",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // BUTTON LUAS & KELILING
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<BangunDatarBloc>().add(
                        HitungLuas(
                          double.parse(panjangCtrl.text),
                          double.parse(lebarCtrl.text),
                        ),
                      );
                    },
                    child: const Text("Hitung Luas"),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      context.read<BangunDatarBloc>().add(
                        HitungKeliling(
                          double.parse(panjangCtrl.text),
                          double.parse(lebarCtrl.text),
                        ),
                      );
                    },
                    child: const Text("Hitung Keliling"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // HASIL
            BlocBuilder<BangunDatarBloc, BangunDatarState>(
              builder: (context, state) {
                return Text(
                  "Hasil: ${state.hasil}",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),

            const Spacer(),

            // RESET
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color.fromARGB(255, 32, 121, 255)),
                onPressed: () {
                  panjangCtrl.clear();
                  lebarCtrl.clear();
                  context.read<BangunDatarBloc>().add(ResetHitung());
                },
                child: const Text("Reset"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
