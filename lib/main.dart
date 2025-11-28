import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'counter_cubit.dart';
import 'pages/page_add.dart';
import 'pages/page_sub.dart';
import 'pages/page_mul.dart';

void main() {
  runApp(BlocProvider(create: (_) => CounterCubit(), child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLoC Counter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/add',
      routes: {
        '/add': (_) => const PageAdd(),
        '/sub': (_) => const PageSub(),
        '/mul': (_) => const PageMul(),
      },
    );
  }
}
