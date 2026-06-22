import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class CounterPage extends ConsumerWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterStep = ref.watch(counterStepProvider);
    final counterValue = ref.watch(counterStateProvider);
    ref.listen(counterStateProvider, (previous, next) {
      if (next > 15) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text("The value of counter $next is greater than 15"),
          ),
        );
      }
    });
    return Scaffold(
      appBar: AppBar(title: Text("Counter Ex4 : Step $counterStep")),
      body: Center(child: Text("Counter Value : $counterValue")),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            onPressed: () {
              ref.read(counterStateProvider.notifier).state -= counterStep;
            },
            child: Icon(Icons.remove),
          ),
          FloatingActionButton.small(
            onPressed: () {
              ref
                  .read(counterStateProvider.notifier)
                  .update((value) => value + counterStep);
            },
            child: Icon(Icons.add),
          ),
          FloatingActionButton.small(
            onPressed: () {
              //ref.invalidate(counterStateProvider);
              ref.refresh(counterStateProvider);
            },
            child: Icon(Icons.refresh),
          ),
        ],
      ),
    );
  }
}
