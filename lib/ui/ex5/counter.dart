import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterState = ref.watch(counterStateNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Counter V5")),
      body: Center(child: Text("Counter Value : $counterState")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            onPressed: () {
              ref.read(counterStateNotifierProvider.notifier).decrement();
            },
            child: Icon(Icons.remove),
          ),
          FloatingActionButton.small(
            onPressed: () {
              ref.read(counterStateNotifierProvider.notifier).increment();
            },
            child: Icon(Icons.add),
          ),
          FloatingActionButton.small(
            onPressed: () {
              ref.refresh(counterStateNotifierProvider);
            },
            child: Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
