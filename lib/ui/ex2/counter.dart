import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterStep = ref.watch(counterStepProvider);
    final counterValue = ref.watch(counterValueProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Counter V1 : Step $counterStep")),
      body: Center(child: Text("Counter Value : $counterValue")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            onPressed: () {},
            child: Icon(Icons.remove),
          ),
          FloatingActionButton.small(onPressed: () {}, child: Icon(Icons.add)),
        ],
      ),
    );
  }
}
