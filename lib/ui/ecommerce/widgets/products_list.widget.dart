import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/providers/products_providers.dart';

class ProductsListWidget extends ConsumerWidget {
  const ProductsListWidget({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final keyword = ref.watch(keywordSearchStateProvider);
    
    // Choose provider based on keyword presence, following the architecture diagram
    final products = keyword.isEmpty
        ? ref.watch(getAllProductsProvider)
        : ref.watch(searchProductsProvider);

    if (products.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 64, color: Colors.grey),
              SizedBox(height: 16),
              Text(
                "No products found",
                style: TextStyle(fontSize: 18, color: Colors.grey, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      itemCount: products.length,
      itemBuilder: (context, index) {
        final product = products[index];

        return Card(
          color: Colors.white,
          elevation: 2.0,
          margin: const EdgeInsets.only(bottom: 12.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15.0),
            side: BorderSide(color: Colors.grey.shade200),
          ),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Product Image on the left
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.0),
                  child: Container(
                    color: Colors.grey.shade50,
                    child: Image.asset(
                      product.image,
                      width: 100,
                      height: 100,
                      fit: BoxFit.contain,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: 100,
                          height: 100,
                          color: Colors.grey.shade200,
                          child: const Icon(Icons.image, color: Colors.grey),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16.0),

                // Details Column on the right
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top Row: ID, Name, and Trash / Shopping Cart icon
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${product.id}',
                                style: TextStyle(
                                  fontSize: 14.0,
                                  color: Colors.grey.shade600,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 18.0,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                          Icon(
                            product.selected ? Icons.shopping_cart : Icons.add_shopping_cart,
                            color: Colors.teal,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4.0),

                      // Price (MAD)
                      Text(
                        "${product.price.toStringAsFixed(1)} MAD",
                        style: const TextStyle(
                          fontSize: 16.0,
                          color: Colors.teal,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 2.0),

                      // Quantity / Units
                      Text(
                        "${product.quantity} Units",
                        style: TextStyle(
                          fontSize: 14.0,
                          color: Colors.grey.shade600,
                        ),
                      ),

                      // Bottom Row: Add button or Quantity counter
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (!product.selected)
                            TextButton(
                              style: TextButton.styleFrom(
                                foregroundColor: Colors.teal,
                                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                              ),
                              onPressed: () {
                                ref
                                    .read(productsNotifierProvider.notifier)
                                    .toggleProductSelection(product.id);
                              },
                              child: const Text(
                                "Add",
                                style: TextStyle(
                                  fontSize: 16.0,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            )
                          else
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove_circle_outline, color: Colors.teal),
                                  onPressed: () {
                                    if (product.quantity > 1) {
                                      ref
                                          .read(productsNotifierProvider.notifier)
                                          .decrementQuantity(product.id);
                                    } else {
                                      ref
                                          .read(productsNotifierProvider.notifier)
                                          .toggleProductSelection(product.id);
                                    }
                                  },
                                ),
                                Text(
                                  "${product.quantity}",
                                  style: const TextStyle(
                                    fontSize: 16.0,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black87,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add_circle_outline, color: Colors.teal),
                                  onPressed: () {
                                    ref
                                        .read(productsNotifierProvider.notifier)
                                        .incrementQuantity(product.id);
                                  },
                                ),
                              ],
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
