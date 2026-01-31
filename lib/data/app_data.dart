import '../models/product.dart';
import '../models/cart_item.dart';

class AppData {
  static String? userEmail;
  static String selectedLocation = 'Patna, Bihar';
  static final List<CartItem> cart = [];

  static final List<Product> products = [
    Product(
      id: '1',
      name: 'Fresh Tomatoes',
      category: 'Vegetables',
      price: 35,
      originalPrice: 50,
      discount: 30,
      imageUrl: 'https://images.unsplash.com/photo-1546094096-0df4bcaaa337?w=400',
      weight: '1 kg',
      rating: 4.5,
      description: 'Farm fresh tomatoes, rich in vitamins and perfect for cooking.',
    ),
    Product(
      id: '2',
      name: 'Red Onions',
      category: 'Vegetables',
      price: 28,
      originalPrice: 40,
      discount: 30,
      imageUrl: 'https://images.unsplash.com/photo-1618512496248-a07fe83aa8cb?w=400',
      weight: '1 kg',
      rating: 4.3,
      description: 'Premium quality red onions, essential for every kitchen.',
    ),
    Product(
      id: '3',
      name: 'Fresh Potatoes',
      category: 'Vegetables',
      price: 22,
      originalPrice: 30,
      discount: 27,
      imageUrl: 'https://images.unsplash.com/photo-1518977676601-b53f82aba655?w=400',
      weight: '1 kg',
      rating: 4.4,
      description: 'High quality potatoes, perfect for all your recipes.',
    ),
    Product(
      id: '4',
      name: 'Fresh Apples',
      category: 'Fruits',
      price: 120,
      originalPrice: 160,
      discount: 25,
      imageUrl: 'https://images.unsplash.com/photo-1560806887-1e4cd0b6cbd6?w=400',
      weight: '1 kg',
      rating: 4.7,
      description: 'Crisp and juicy apples, packed with nutrients.',
    ),
    Product(
      id: '5',
      name: 'Fresh Milk',
      category: 'Dairy',
      price: 60,
      originalPrice: 65,
      discount: 8,
      imageUrl: 'https://images.unsplash.com/photo-1563636619-e9143da7973b?w=400',
      weight: '1 L',
      rating: 4.6,
      description: 'Pure and fresh dairy milk, delivered daily.',
    ),
    Product(
      id: '6',
      name: 'Whole Wheat Bread',
      category: 'Bakery',
      price: 45,
      originalPrice: 55,
      discount: 18,
      imageUrl: 'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=400',
      weight: '400 g',
      rating: 4.4,
      description: 'Soft and healthy whole wheat bread, baked fresh.',
    ),
    Product(
      id: '7',
      name: 'Basmati Rice',
      category: 'Staples',
      price: 180,
      originalPrice: 220,
      discount: 18,
      imageUrl: 'https://images.unsplash.com/photo-1586201375761-83865001e31c?w=400',
      weight: '5 kg',
      rating: 4.8,
      description: 'Premium quality basmati rice with long grains.',
    ),
    Product(
      id: '8',
      name: 'Cooking Oil',
      category: 'Staples',
      price: 185,
      originalPrice: 210,
      discount: 12,
      imageUrl: 'https://images.unsplash.com/photo-1474979266404-7eaacbcd87c5?w=400',
      weight: '1 L',
      rating: 4.5,
      description: 'Refined cooking oil for healthy cooking.',
    ),
    Product(
      id: '9',
      name: 'Potato Chips',
      category: 'Snacks',
      price: 20,
      originalPrice: 25,
      discount: 20,
      imageUrl: 'https://images.unsplash.com/photo-1566478989037-eec170784d0b?w=400',
      weight: '50 g',
      rating: 4.2,
      description: 'Crispy and delicious potato chips for snacking.',
    ),
    Product(
      id: '10',
      name: 'Cola Soft Drink',
      category: 'Beverages',
      price: 40,
      originalPrice: 45,
      discount: 11,
      imageUrl: 'https://images.unsplash.com/photo-1554866585-cd94860890b7?w=400',
      weight: '750 ml',
      rating: 4.1,
      description: 'Refreshing cola drink, perfect for any occasion.',
    ),
    Product(
      id: '11',
      name: 'Fresh Bananas',
      category: 'Fruits',
      price: 48,
      originalPrice: 60,
      discount: 20,
      imageUrl: 'https://images.unsplash.com/photo-1603833665858-e61d17a86224?w=400',
      weight: '1 dozen',
      rating: 4.5,
      description: 'Fresh and ripe bananas, rich in potassium.',
    ),
    Product(
      id: '12',
      name: 'Fresh Carrots',
      category: 'Vegetables',
      price: 32,
      originalPrice: 45,
      discount: 29,
      imageUrl: 'https://images.unsplash.com/photo-1598170845058-32b9d6a5da37?w=400',
      weight: '1 kg',
      rating: 4.4,
      description: 'Crunchy and sweet carrots, great for salads.',
    ),
  ];

  static List<String> get categories {
    final cats = products.map((p) => p.category).toSet().toList();
    cats.sort();
    return cats;
  }

  static List<Product> getProductsByCategory(String category) {
    return products.where((p) => p.category == category).toList();
  }

  static void addToCart(Product product) {
    final existingItem = cart.firstWhere(
      (item) => item.product.id == product.id,
      orElse: () => CartItem(product: product, quantity: 0),
    );

    if (existingItem.quantity == 0) {
      cart.add(CartItem(product: product, quantity: 1));
    } else {
      existingItem.quantity++;
    }
  }

  static void removeFromCart(String productId) {
    cart.removeWhere((item) => item.product.id == productId);
  }

  static void updateQuantity(String productId, int quantity) {
    final item = cart.firstWhere((item) => item.product.id == productId);
    if (quantity <= 0) {
      removeFromCart(productId);
    } else {
      item.quantity = quantity;
    }
  }

  static int getProductQuantity(String productId) {
    try {
      final item = cart.firstWhere((item) => item.product.id == productId);
      return item.quantity;
    } catch (e) {
      return 0;
    }
  }

  static double getSubtotal() {
    return cart.fold(0, (sum, item) => sum + item.totalPrice);
  }

  static double calculateDelivery(double distance) {
    if (distance <= 3) return 0;
    return 30 + ((distance - 3).ceil() * 5);
  }

  static void clearCart() {
    cart.clear();
  }
}