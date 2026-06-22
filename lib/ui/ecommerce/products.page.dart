import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/ui/ecommerce/widgets/app_drawer.widget.dart';
import 'package:riverpod_app/ui/ecommerce/widgets/header.widget.dart';
import 'package:riverpod_app/ui/ecommerce/widgets/keyword_search.widget.dart';
import 'package:riverpod_app/ui/ecommerce/widgets/products_list.widget.dart';

class ProductsPage extends ConsumerWidget {
  const ProductsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return const Scaffold(
      appBar: HeaderWidget(),
      drawer: AppDrawer(activePage: 'products'),
      body: Column(
        children: [
          KeywordSearchWidget(),
          Expanded(
            child: ProductsListWidget(),
          ),
        ],
      ),
    );
  }
}
