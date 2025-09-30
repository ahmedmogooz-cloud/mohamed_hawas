import 'package:flutter/material.dart';
import '../widgets/drawer_widget.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerWidget(userName: 'Ahmed', email: 'ahmed@example.com'),
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 50, child: Icon(Icons.person, size: 50)),
            SizedBox(height: 10),
            Text(
              'Ahmed',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Text('ahmed@example.com'),
            Text('Job: Developer'),
            SizedBox(height: 20),
            Text(
              'Wishlist',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // TODO: List Wishlist items
            SizedBox(height: 20),
            Text(
              'Previous Orders',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            // TODO: List Orders
          ],
        ),
      ),
    );
  }
}
