import 'package:flutter/material.dart';
import '../../data/app_data.dart';
import '../checkout/checkout_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _updateCart() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final cart = AppData.cart;
    final subtotal = AppData.getSubtotal();
    final delivery = AppData.calculateDelivery(4.5);
    final total = subtotal + delivery;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: cart.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(
                    Icons.shopping_cart_outlined,
                    size: 120,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Your cart is empty',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Add products to get started',
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.length,
                    itemBuilder: (context, index) {
                      final item = cart[index];

                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 8),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  item.product.imageUrl,
                                  width: 80,
                                  height: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder:
                                      (context, error, stackTrace) {
                                    return const SizedBox(
                                      width: 80,
                                      height: 80,
                                      child: Icon(Icons.broken_image),
                                    );
                                  },
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item.product.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.product.weight,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        Text(
                                          '₹${item.product.price}',
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color:
                                                Color(0xFF22C55E),
                                          ),
                                        ),
                                        const Spacer(),
                                        Container(
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                                color: const Color(
                                                    0xFF22C55E)),
                                            borderRadius:
                                                BorderRadius.circular(
                                                    8),
                                          ),
                                          child: Row(
                                            children: [
                                              IconButton(
                                                icon: const Icon(
                                                    Icons.remove),
                                                onPressed: () {
                                                  AppData.updateQuantity(
                                                      item.product.id,
                                                      item.quantity -
                                                          1);
                                                  _updateCart();
                                                },
                                                color: const Color(
                                                    0xFF22C55E),
                                              ),
                                              Text(
                                                item.quantity
                                                    .toString(),
                                                style: const TextStyle(
                                                    fontWeight:
                                                        FontWeight
                                                            .bold),
                                              ),
                                              IconButton(
                                                icon: const Icon(
                                                    Icons.add),
                                                onPressed: () {
                                                  AppData.updateQuantity(
                                                      item.product.id,
                                                      item.quantity +
                                                          1);
                                                  _updateCart();
                                                },
                                                color: const Color(
                                                    0xFF22C55E),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                    Icons.delete_outline),
                                color: Colors.red,
                                onPressed: () {
                                  AppData.removeFromCart(
                                      item.product.id);
                                  _updateCart();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  child: Column(
                    children: [
                      _buildPriceRow(
                          'Subtotal', subtotal),
                      const SizedBox(height: 8),
                      _buildPriceRow(
                          'Delivery',
                          delivery == 0
                              ? null
                              : delivery,
                          isFree:
                              delivery == 0),
                      const Divider(height: 24),
                      _buildPriceRow(
                        'Total',
                        total,
                        isBold: true,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  const CheckoutScreen(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color(0xFF22C55E),
                          foregroundColor:
                              Colors.white,
                          minimumSize: const Size(
                              double.infinity, 50),
                        ),
                        child: const Text(
                          'Proceed to Checkout',
                          style: TextStyle(
                              fontWeight:
                                  FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildPriceRow(String label, double? amount,
      {bool isBold = false, bool isFree = false}) {
    return Row(
      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
              fontWeight:
                  isBold ? FontWeight.bold : FontWeight.normal,
              fontSize: isBold ? 18 : 14),
        ),
        Text(
          isFree
              ? 'FREE'
              : '₹${amount!.toStringAsFixed(2)}',
          style: TextStyle(
            fontWeight:
                isBold ? FontWeight.bold : FontWeight.normal,
            color: isFree
                ? const Color(0xFF22C55E)
                : Colors.black,
            fontSize: isBold ? 18 : 14,
          ),
        ),
      ],
    );
  }
}
