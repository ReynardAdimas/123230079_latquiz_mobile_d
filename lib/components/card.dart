import 'package:flutter/material.dart';

class CardGame extends StatelessWidget {
  final String title; 
  final String publisher; 
  final String image;
  final String description;
  const CardGame({
    super.key, 
    required this.title, 
    required this.publisher, 
    required this.image, 
    required this.description
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
         ClipRRect(
          borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
          child: Image.network(
            image, 
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
         ), 
         Padding(
          padding: EdgeInsets.all(10), 
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title, 
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 16
                ),
              ), 
              SizedBox(height: 4,), 
              Text(
                publisher, 
                style: TextStyle(color: Colors.grey),
              ), 
              SizedBox(height: 6,), 
              Text(
                description, 
                maxLines: 2, 
                overflow: TextOverflow.ellipsis,
              )
            ],
          ),
        )
        ],
      ),
    );
  }
}