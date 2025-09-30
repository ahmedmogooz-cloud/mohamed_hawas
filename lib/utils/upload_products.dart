import 'package:cloud_firestore/cloud_firestore.dart';

final FirebaseFirestore _db = FirebaseFirestore.instance;

Future<void> uploadProducts() async {
  List<Map<String, dynamic>> products = [];

  // Youth Pajamas 1-10
  for (int i = 1; i <= 10; i++) {
    products.add({
      'name': 'Youth Pajamas $i',
      'description': 'Comfortable youth pajamas $i',
      'category': 'Youth Pajamas',
      'price': 15.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // Pajamas 11-20
  for (int i = 11; i <= 20; i++) {
    products.add({
      'name': 'Pajamas $i',
      'description': 'Comfortable pajamas $i',
      'category': 'Pajamas',
      'price': 20.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // T-shirts 21-30
  for (int i = 21; i <= 30; i++) {
    products.add({
      'name': 'T-shirt $i',
      'description': 'Stylish T-shirt $i',
      'category': 'T-shirts',
      'price': 12.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // Hoodies 31-40
  for (int i = 31; i <= 40; i++) {
    products.add({
      'name': 'Hoodie $i',
      'description': 'Warm hoodie $i',
      'category': 'Hoodies',
      'price': 25.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // Bomber Jacket 41-50
  for (int i = 41; i <= 50; i++) {
    products.add({
      'name': 'Bomber Jacket $i',
      'description': 'Trendy bomber jacket $i',
      'category': 'Bomber Jacket',
      'price': 40.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // Leather Jacket 51-60
  for (int i = 51; i <= 60; i++) {
    products.add({
      'name': 'Leather Jacket $i',
      'description': 'Premium leather jacket $i',
      'category': 'Leather Jacket',
      'price': 50.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // Coats 61-70
  for (int i = 61; i <= 70; i++) {
    products.add({
      'name': 'Coat $i',
      'description': 'Elegant coat $i',
      'category': 'Coats',
      'price': 45.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  // Coaches 71-80
  for (int i = 71; i <= 80; i++) {
    products.add({
      'name': 'Coach $i',
      'description': 'Stylish coach $i',
      'category': 'Coaches',
      'price': 30.0 + i,
      'image': 'assets/images/$i.png',
    });
  }

  for (var p in products) {
    await _db.collection('products').add(p);
    print('Uploaded: ${p['name']}');
  }

  print('All products uploaded!');
}
