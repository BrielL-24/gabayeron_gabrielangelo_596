class Product {
  final int? id;
  final String name;
  final double price;
  final int quantitty;

  Product({
    this.id,
    required this.name,
    required this.price,
    required this.quantitty,
  });

  // From database
  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
      id: map['id'],
      name: map['name'],
      price: map['price'],
      quantitty: map['quantitty'],
    );
  }

  // To database
  Map<String, dynamic> toMap() {
    return {'name': name, 'price': price, 'quantitty': quantitty};
  }
}