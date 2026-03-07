import 'package:flutter/material.dart';
import 'package:lat_kuis/models/data.dart';

class DetailsPage extends StatelessWidget {
  final Game game;
  const DetailsPage({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Image.network(game.cover), 
            SizedBox(height: 10,),
            Container(
              decoration: BoxDecoration(
                color: Colors.white, 
                borderRadius: BorderRadius.circular(12)
              ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  children: [
                    Text(game.title, style: TextStyle(fontWeight: FontWeight.bold),), 
                    Text("${game.publisher} - ${game.date}"), 
                    Divider(), 
                    Text(game.description)
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}