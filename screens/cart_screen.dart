import 'package:flutter/material.dart';

class CartScreen extends StatelessWidget {
  final List<Map<String, dynamic>> cartItems;

  const CartScreen({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("My Cart")),
      body: cartItems.isEmpty
          ? const Center(child: Text("Your cart is empty"))
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return ListTile(
                  leading:
                      Image.network(item['imageUrl'], width: 50, height: 50),
                  title: Text(item['name']),
                  subtitle: Text("\$${item['price']}"),
                  trailing: Text("x${item['quantity']}"),
                );
              },
            ),
    );
  }
}
