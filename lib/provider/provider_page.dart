import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_provider.dart';

class ProviderPage extends StatelessWidget {
  const ProviderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CounterProvider(),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Provider Demo'),
          backgroundColor: Colors.blue,
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Provider Counter',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Consumer<CounterProvider>(
                builder: (context, counter, child) => Text(
                  '${counter.count}',
                  style: const TextStyle(fontSize: 48, color: Colors.blue),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Consumer<CounterProvider>(
                    builder: (context, counter, child) => IconButton(
                      icon: const Icon(Icons.remove),
                      onPressed: counter.decrement,
                      iconSize: 32,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Consumer<CounterProvider>(
                    builder: (context, counter, child) => IconButton(
                      icon: const Icon(Icons.add),
                      onPressed: counter.increment,
                      iconSize: 32,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Consumer<CounterProvider>(
                    builder: (context, counter, child) => ElevatedButton(
                      onPressed: counter.reset,
                      child: const Text('Reset'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
