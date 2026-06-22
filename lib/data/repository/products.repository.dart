import 'package:riverpod_app/data/model/product.model.dart';

class ProductsRepository {
  // Static list of products matching the screenshots
  final List<Product> _products = [
    Product(
      id: 1,
      name: "Computer",
      price: 22000.0,
      image: "assets/images/computer.png",
      selected: true, // Matching screenshot: 1 Computer is in cart (Remove button)
      quantity: 1,
    ),
    Product(
      id: 2,
      name: "Printer",
      price: 800.0,
      image: "assets/images/printer.png",
      selected: true, // Matching screenshot: 2 Printer is in cart (Remove button)
      quantity: 1,
    ),
    Product(
      id: 3,
      name: "Smart Phone",
      price: 1100.0,
      image: "assets/images/smartphone.png",
      selected: false, // Matching screenshot: 3 Smart Phone is not in cart (Add button)
      quantity: 1,
    ),
    Product(
      id: 4,
      name: "Tablet",
      price: 4500.0,
      image: "assets/images/computer.png",
      selected: false,
      quantity: 1,
    ),
    Product(
      id: 5,
      name: "Smart Watch",
      price: 1500.0,
      image: "assets/images/smartphone.png",
      selected: false,
      quantity: 1,
    ),
  ];

  List<Product> getAllProducts() {
    return List.from(_products);
  }

  List<Product> searchProducts(String keyword) {
    if (keyword.isEmpty) {
      return getAllProducts();
    }
    return _products
        .where((product) =>
            product.name.toLowerCase().contains(keyword.toLowerCase()))
        .toList();
  }
}
