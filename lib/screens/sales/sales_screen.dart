import 'package:flutter/material.dart';
import 'package:savvy/app/theme.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  final List<Map<String, dynamic>> _cartItems = [];
  final List<Map<String, dynamic>> _products = [
    {'id': 1, 'name': 'Espresso', 'price': 3.50, 'category': 'Coffee', 'icon': Icons.coffee},
    {'id': 2, 'name': 'Latte', 'price': 4.50, 'category': 'Coffee', 'icon': Icons.coffee_maker},
    {'id': 3, 'name': 'Cappuccino', 'price': 4.25, 'category': 'Coffee', 'icon': Icons.local_cafe},
    {'id': 4, 'name': 'Muffin', 'price': 3.00, 'category': 'Pastry', 'icon': Icons.bakery_dining},
    {'id': 5, 'name': 'Croissant', 'price': 2.75, 'category': 'Pastry', 'icon': Icons.breakfast_dining},
    {'id': 6, 'name': 'Green Tea', 'price': 2.50, 'category': 'Tea', 'icon': Icons.emoji_food_beverage},
  ];

  double get _totalAmount {
    return _cartItems.fold(0, (sum, item) => sum + (item['price'] * item['quantity']));
  }

  void _addToCart(Map<String, dynamic> product) {
    setState(() {
      final index = _cartItems.indexWhere((item) => item['id'] == product['id']);
      if (index >= 0) {
        _cartItems[index]['quantity']++;
      } else {
        _cartItems.add({...product, 'quantity': 1});
      }
    });
  }

  void _removeFromCart(int index) {
    setState(() {
      if (_cartItems[index]['quantity'] > 1) {
        _cartItems[index]['quantity']--;
      } else {
        _cartItems.removeAt(index);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('New Sale'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.qr_code_scanner),
            onPressed: () {},
          ),
        ],
      ),
      body: Row(
        children: [
          // Products Section
          Expanded(
            flex: 3,
            child: Column(
              children: [
                // Category Filter (Horizontal)
                SizedBox(
                  height: 60,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      _CategoryChip(label: 'All', isSelected: true),
                      _CategoryChip(label: 'Coffee'),
                      _CategoryChip(label: 'Tea'),
                      _CategoryChip(label: 'Pastry'),
                      _CategoryChip(label: 'Sandwich'),
                    ],
                  ),
                ),
                // Products Grid
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(16),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                      childAspectRatio: 0.85,
                    ),
                    itemCount: _products.length,
                    itemBuilder: (context, index) {
                      final product = _products[index];
                      return _ProductCard(
                        product: product,
                        onTap: () => _addToCart(product),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          // Cart Section
          Expanded(
            flex: 2,
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                border: Border(left: BorderSide(color: Colors.black12)),
              ),
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Current Order',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        Icon(Icons.shopping_basket_outlined, color: AppTheme.primaryBlue),
                      ],
                    ),
                  ),
                  const Divider(height: 1),
                  // Cart Items
                  Expanded(
                    child: _cartItems.isEmpty
                        ? const Center(child: Text('Your basket is empty'))
                        : ListView.separated(
                            padding: const EdgeInsets.all(16),
                            itemCount: _cartItems.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final item = _cartItems[index];
                              return _CartItemTile(
                                item: item,
                                onRemove: () => _removeFromCart(index),
                              );
                            },
                          ),
                  ),
                  const Divider(height: 1),
                  // Order Summary & Checkout
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total Amount',
                              style: TextStyle(fontSize: 18, color: Colors.black54),
                            ),
                            Text(
                              '\$${_totalAmount.toStringAsFixed(2)}',
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.primaryBlue,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        ElevatedButton(
                          onPressed: _cartItems.isEmpty
                              ? null
                              : () => Navigator.pushNamed(context, '/payment'),
                          child: const Text('CONTINUE TO PAYMENT'),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  const _CategoryChip({required this.label, this.isSelected = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: isSelected ? AppTheme.primaryBlue : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isSelected ? AppTheme.primaryBlue : Colors.black12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.black87,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final Map<String, dynamic> product;
  final VoidCallback onTap;
  const _ProductCard({required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.black12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppTheme.primaryBlue.withOpacity(0.05),
                  shape: BoxShape.circle,
                ),
                child: Icon(product['icon'], color: AppTheme.primaryBlue, size: 28),
              ),
              const SizedBox(height: 12),
              Text(
                product['name'],
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 4),
              Text(
                '\$${product['price'].toStringAsFixed(2)}',
                style: const TextStyle(color: AppTheme.neutralGray, fontSize: 13),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final Map<String, dynamic> item;
  final VoidCallback onRemove;
  const _CartItemTile({required this.item, required this.onRemove});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['name'],
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                ),
                Text(
                  '${item['quantity']}x @ \$${item['price'].toStringAsFixed(2)}',
                  style: const TextStyle(color: Colors.black54, fontSize: 12),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.remove_circle_outline, color: AppTheme.errorRed, size: 20),
            onPressed: onRemove,
          ),
          Text(
            '\$${(item['price'] * item['quantity']).toStringAsFixed(2)}',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
