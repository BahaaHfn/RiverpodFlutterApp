import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Consumer(
          builder:
              (context, ref, child) =>
                  Text("Counter V2 : Step ${ref.watch(counterStepProvider)}"),
        ),
      ),
      body: Center(
        child: Consumer(
          builder:
              (context, ref, child) =>
                  Text("Counter Value : ${ref.watch(counterValueProvider)}"),
        ),
      ),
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
