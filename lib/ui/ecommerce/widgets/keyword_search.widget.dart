import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/products_providers.dart';

class KeywordSearchWidget extends ConsumerStatefulWidget {
  const KeywordSearchWidget({super.key});

  @override
  ConsumerState<KeywordSearchWidget> createState() => _KeywordSearchWidgetState();
}

class _KeywordSearchWidgetState extends ConsumerState<KeywordSearchWidget> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    // Retrieve initial value from provider
    final initialVal = ref.read(keywordSearchStateProvider);
    _controller = TextEditingController(text: initialVal);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Listen to changes in the search provider to sync the controller (e.g. if cleared from outside)
    ref.listen<String>(keywordSearchStateProvider, (prev, next) {
      if (next != _controller.text) {
        _controller.text = next;
      }
    });

    final currentQuery = ref.watch(keywordSearchStateProvider);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: _controller,
        onChanged: (val) {
          ref.read(keywordSearchStateProvider.notifier).state = val;
        },
        decoration: InputDecoration(
          hintText: "Search Products",
          hintStyle: TextStyle(color: Colors.grey.shade500, fontSize: 16),
          prefixIcon: const Icon(Icons.search, color: Colors.teal),
          suffixIcon: currentQuery.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.clear, color: Colors.teal),
                  onPressed: () {
                    _controller.clear();
                    ref.read(keywordSearchStateProvider.notifier).state = "";
                  },
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
        ),
      ),
    );
  }
}
