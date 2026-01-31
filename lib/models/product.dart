class Product {
  final String id;
  final String name;
  final String category;
  final double price;
  final double originalPrice;
  final int discount;
  final String imageUrl;
  final String weight;
  final double rating;
  final String description;

  Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.originalPrice,
    required this.discount,
    required this.imageUrl,
    required this.weight,
    required this.rating,
    this.description = 'Fresh and high quality product delivered to your doorstep.',
  });
}