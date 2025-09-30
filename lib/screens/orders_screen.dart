import 'package:flutter/material.dart';
import '../services/firestore_service.dart';
import '../models/order_model.dart';

class OrdersScreen extends StatelessWidget {
  final FirestoreService _service = FirestoreService();
  final String userId = 'currentUserId';

  OrdersScreen({super.key}); // Replace with actual userId

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Orders')),
      body: StreamBuilder<List<Order>>(
        stream: _service.getOrders(userId),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return Center(child: CircularProgressIndicator());
          }
          var orders = snapshot.data!;
          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              var order = orders[index];
              return Card(
                margin: EdgeInsets.all(10),
                child: ExpansionTile(
                  title: Text(
                    'Order ${order.id} - \$${order.totalPrice.toStringAsFixed(2)}',
                  ),
                  children: order.items
                      .map(
                        (item) => ListTile(
                          title: Text(item.product.name),
                          subtitle: Text(
                            "Qty: ${item.quantity} - \$${(item.product.price * item.quantity).toStringAsFixed(2)}",
                          ),
                        ),
                      )
                      .toList(),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
