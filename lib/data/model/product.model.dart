class Product {
  final int id;
  final String name;
  final double price;
  final String image;
  final bool selected;
  final int quantity;

  Product({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    this.selected = false,
    this.quantity = 1,
  });

  Product copyWith({
    int? id,
    String? name,
    double? price,
    String? image,
    bool? selected,
    int? quantity,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      image: image ?? this.image,
      selected: selected ?? this.selected,
      quantity: quantity ?? this.quantity,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Product &&
          runtimeType == other.runtimeType &&
          id == other.id &&
          name == other.name &&
          price == other.price &&
          image == other.image &&
          selected == other.selected &&
          quantity == other.quantity;

  @override
  int get hashCode =>
      id.hashCode ^
      name.hashCode ^
      price.hashCode ^
      image.hashCode ^
      selected.hashCode ^
      quantity.hashCode;
}
