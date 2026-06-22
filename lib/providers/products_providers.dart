import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_app/data/model/product.model.dart';
import 'package:riverpod_app/data/repository/products.repository.dart';

// Product Repository Provider
final productRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepository();
});

// Products Notifier and Provider
class ProductsNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    final repo = ref.watch(productRepositoryProvider);
    return repo.getAllProducts();
  }

  void toggleProductSelection(int id) {
    state = [
      for (final product in state)
        if (product.id == id)
          product.copyWith(selected: !product.selected)
        else
          product,
    ];
  }

  void incrementQuantity(int id) {
    state = [
      for (final product in state)
        if (product.id == id)
          product.copyWith(quantity: product.quantity + 1)
        else
          product,
    ];
  }

  void decrementQuantity(int id) {
    state = [
      for (final product in state)
        if (product.id == id && product.quantity > 1)
          product.copyWith(quantity: product.quantity - 1)
        else
          product,
    ];
  }

  void removeFromCart(int id) {
    state = [
      for (final product in state)
        if (product.id == id)
          product.copyWith(selected: false, quantity: 1)
        else
          product,
    ];
  }
}

final productsNotifierProvider =
    NotifierProvider<ProductsNotifier, List<Product>>(() {
      return ProductsNotifier();
    });

// Card Notifier (Cart) and Provider
class CardNotifier extends Notifier<List<Product>> {
  @override
  List<Product> build() {
    // Watches the products master list; filters only the selected items.
    final products = ref.watch(productsNotifierProvider);
    return products.where((product) => product.selected).toList();
  }

  void toggleProductSelection(int id) {
    ref.read(productsNotifierProvider.notifier).toggleProductSelection(id);
  }

  void incrementQuantity(int id) {
    ref.read(productsNotifierProvider.notifier).incrementQuantity(id);
  }

  void decrementQuantity(int id) {
    ref.read(productsNotifierProvider.notifier).decrementQuantity(id);
  }

  void removeFromCart(int id) {
    ref.read(productsNotifierProvider.notifier).removeFromCart(id);
  }
}

final cardNotifierProvider = NotifierProvider<CardNotifier, List<Product>>(() {
  return CardNotifier();
});

// Total Amount Provider
final totalAmountProvider = Provider<double>((ref) {
  final cart = ref.watch(cardNotifierProvider);
  return cart.fold(
    0.0,
    (sum, product) => sum + (product.price * product.quantity),
  );
});

// Count of Selected Products Provider
final countOfSelectedProductsProvider = Provider<int>((ref) {
  final cart = ref.watch(cardNotifierProvider);
  return cart.fold(0, (sum, product) => sum + product.quantity);
});

// Keyword Search State Provider
final keywordSearchStateProvider = StateProvider<String>((ref) {
  return "";
});

// Search Products Provider
final searchProductsProvider = Provider<List<Product>>((ref) {
  final keyword = ref.watch(keywordSearchStateProvider);
  final products = ref.watch(productsNotifierProvider);
  if (keyword.isEmpty) {
    return products;
  }
  return products
      .where(
        (product) => product.name.toLowerCase().contains(keyword.toLowerCase()),
      )
      .toList();
});

// Get All Products Provider
final getAllProductsProvider = Provider<List<Product>>((ref) {
  return ref.watch(productsNotifierProvider);
});
