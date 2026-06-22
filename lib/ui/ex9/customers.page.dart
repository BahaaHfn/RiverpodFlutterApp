import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/providers.dart';

class CustomersPage extends ConsumerWidget {
  const CustomersPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final customers = ref.watch(customerNotifierProvider);
    return Scaffold(
      appBar: AppBar(title: Text("Customers")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              onChanged:
                  (value) => ref
                      .read(customerNotifierProvider.notifier)
                      .filterCustomers(value),
              decoration: InputDecoration(hintText: "Search by name"),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemBuilder:
                  (context, index) => ListTile(
                    title: Text(customers[index]['name']),
                    subtitle: Text(customers[index]['job']),
                  ),
              separatorBuilder: (context, index) => Divider(),
              itemCount: (customers as List).length,
            ),
          ),
        ],
      ),
    );
  }
}
