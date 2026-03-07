import 'package:flutter/material.dart';
import 'package:lat_kuis/models/data.dart';

class CardGame extends StatelessWidget {
  final Game game; 
  final VoidCallback onLike; 
  const CardGame({
    super.key, 
    required this.game, 
    required this.onLike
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
            game.cover, 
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
                game.title, 
                style: TextStyle(
                  fontWeight: FontWeight.bold, 
                  fontSize: 16
                ),
              ), 
              SizedBox(height: 4,), 
              Text(
                game.publisher, 
                style: TextStyle(color: Colors.grey),
              ), 
              SizedBox(height: 6,), 
              Text(
                game.description, 
                maxLines: 2, 
                overflow: TextOverflow.ellipsis,
              ), 
              SizedBox(height: 10,), 
              Row(
                children: [
                  IconButton(
                    onPressed: onLike, 
                    icon: Icon(game.isLiked ? Icons.favorite : Icons.favorite_border, color: Colors.red,)
                  ), 
                  Text("${game.likes} likes")
                ],
              )
            ],
          ),
        )
        ],
      ),
    );
  }
}