import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../counter_cubit.dart';

class PageMul extends StatefulWidget {
  const PageMul({super.key});

  @override
  State<PageMul> createState() => _PageMulState();
}

class _PageMulState extends State<PageMul> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Perkalian")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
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

            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Masukkan angka",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {
                final input = int.tryParse(controller.text) ?? 1;
                context.read<CounterCubit>().multiply(input);
              },
              child: const Text("Kali"),
            ),

            const Spacer(),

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
