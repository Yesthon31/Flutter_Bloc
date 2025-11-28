import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../counter_cubit.dart';

class PageAdd extends StatefulWidget {
  const PageAdd({super.key});

  @override
  State<PageAdd> createState() => _PageAddState();
}

class _PageAddState extends State<PageAdd> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Penjumlahan")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            /// Tampilkan angka global
            BlocBuilder<CounterCubit, int>(
              builder: (context, value) => Text(
                "$value",
                style: const TextStyle(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            /// Input angka
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Masukkan angka",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            /// Tombol Tambah
            ElevatedButton(
              onPressed: () {
                final input = int.tryParse(controller.text) ?? 0;
                context.read<CounterCubit>().add(input);
              },
              child: const Text("Tambah"),
            ),

            const Spacer(),

            /// Navigasi
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _navButton(context, "/add", "Tambah"),
                _navButton(context, "/sub", "Kurang"),
                _navButton(context, "/mul", "Kali"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  ElevatedButton _navButton(BuildContext context, String route, String label) {
    return ElevatedButton(
      onPressed: () => Navigator.pushReplacementNamed(context, route),
      child: Text(label),
    );
  }
}
