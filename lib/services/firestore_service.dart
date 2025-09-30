import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import '../models/product_model.dart';
import '../models/cart_model.dart';
import '../models/order_model.dart';

class FirestoreService {
  final FirebaseFirestore _db = FirebaseFirestore.instance;

  // Products
  Stream<List<Product>> getProducts() {
    return _db
        .collection('products')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => Product.fromMap(doc.data(), doc.id))
              .toList(),
        );
  }

  // Cart
  Stream<List<CartItem>> getCart(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('cart')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            var data = doc.data();
            return CartItem(
              product: Product.fromMap(data, data['productId']),
              quantity: data['quantity'] ?? 1,
            );
          }).toList(),
        );
  }

  Future<void> addToCart(String userId, CartItem item) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('cart')
        .add(item.toMap());
  }

  // Orders
  Stream<List<Order>> getOrders(String userId) {
    return _db
        .collection('users')
        .doc(userId)
        .collection('orders')
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            var data = doc.data();
            var items = (data['items'] as List).map((i) {
              return CartItem(
                product: Product.fromMap(i, i['productId']),
                quantity: i['quantity'],
              );
            }).toList();
            return Order(
              id: doc.id,
              items: items,
              totalPrice: data['totalPrice'],
            );
          }).toList(),
        );
  }

  Future<void> addOrder(String userId, Order order) async {
    await _db
        .collection('users')
        .doc(userId)
        .collection('orders')
        .add(order.toMap());
  }
}
