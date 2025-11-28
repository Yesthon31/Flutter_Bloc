import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../counter_cubit.dart';

class PageSub extends StatefulWidget {
  const PageSub({super.key});

  @override
  State<PageSub> createState() => _PageSubState();
}

class _PageSubState extends State<PageSub> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Halaman Pengurangan")),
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
                final input = int.tryParse(controller.text) ?? 0;
                context.read<CounterCubit>().subtract(input);
              },
              child: const Text("Kurangi"),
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
