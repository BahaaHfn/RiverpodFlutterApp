import 'package:flutter/material.dart';

class CounterPage extends StatelessWidget {
  const CounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Counter V0 (Step = 1)")),
      body: Center(child: Text("Counter Value : 1")),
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
