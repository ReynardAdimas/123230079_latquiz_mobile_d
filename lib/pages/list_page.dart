import 'package:flutter/material.dart';

class ListPage extends StatelessWidget {
  final String username;
  const ListPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome,", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),), 
            Text("Dimas", style: TextStyle(fontSize: 12),)
          ],
        ),
        actions: [
          Icon(Icons.account_circle_outlined)
        ],
      ),
    );
  }
}