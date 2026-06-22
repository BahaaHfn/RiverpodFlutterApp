import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class CounterStreamPage extends ConsumerWidget {
  const CounterStreamPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final counterStream = ref.watch(counterStreamProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Counter Stream")),
      body: Center(
        child: counterStream.when(
          data: (data) => Text(data.toString()),
          error: (error, stackTrace) => Text(error.toString()),
          loading: () => CircularProgressIndicator(),
        ),
      ),
    );
  }
}
