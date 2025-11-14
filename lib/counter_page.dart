import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:semana_3_practica/counter_buttons.dart';
import 'package:semana_3_practica/counter_provider.dart';
import 'package:semana_3_practica/counter_text.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final value = context.watch<CounterProvider>().value;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Contador con Provider'),
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CounterText(value: value),
          const SizedBox(height: 16),
          const CounterButtons(),
        ],
      ),
    );
  }
}
