class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.colors,
    this.isNew = false,
  });

  final String id;
  final String name;
  final String category;
  final String description;
  final double price;
  final double rating;
  final String imageUrl;
  final List<String> colors;
  final bool isNew;
}

class CartLine {
  const CartLine({required this.product, required this.quantity});

  final Product product;
  final int quantity;
  double get total => product.price * quantity;

  CartLine copyWith({int? quantity}) =>
      CartLine(product: product, quantity: quantity ?? this.quantity);
}
