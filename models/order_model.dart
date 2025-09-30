import 'cart_model.dart';

class Order {
  String id;
  List<CartItem> items;
  double totalPrice;

  Order({required this.id, required this.items, required this.totalPrice});

  Map<String, dynamic> toMap() {
    return {
      'totalPrice': totalPrice,
      'items': items.map((e) => e.toMap()).toList(),
    };
  }
}
