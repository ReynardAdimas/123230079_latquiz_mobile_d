import 'package:flutter/material.dart';
import 'package:lat_kuis/components/card.dart';
import 'package:lat_kuis/pages/details_page.dart';
import '../services/game_service.dart';
import '../models/data.dart';

class ListPage extends StatefulWidget {
  final String username;
  const ListPage({super.key, required this.username});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  late Future<List<Game>> games; 
  String _searchKeyword = "";
  @override 
  void initState() {
    super.initState(); 
    games = GameService.fetchGames();
  } 

  void likeLogic(Game game) {
    setState(() {
      if(game.isLiked) {
        game.likes--; 
        game.isLiked = false;
      } else {
        game.likes++; 
        game.isLiked = true;
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.purple.shade50,
      appBar: AppBar(
        backgroundColor: Colors.purple.shade50,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Welcome,", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),), 
            Text(widget.username, style: TextStyle(fontSize: 12),)
          ],
        ),
        actions: [
          Icon(Icons.account_circle_outlined, size: 35,)
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            TextField(
              onChanged: (value){
                setState(() {
                  _searchKeyword = value;
                });
              },
              decoration: InputDecoration(
                label: Text("Search Game"), 
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20), 
                  borderSide: BorderSide.none
                ), 
                suffixIcon: IconButton(
                  onPressed: (){}, 
                  icon: Icon(Icons.search)
                ), 
                filled: true, 
                fillColor: Colors.white, 
                contentPadding: EdgeInsets.symmetric(
                  vertical: 8, 
                  horizontal: 10
                )
              ),
            ), 
            Divider(
              thickness: 1,
              color: Colors.black,
            ), 
           Expanded(
            child: FutureBuilder<List<Game>>(
              future: games, 
              builder: (context, snapshot) {
                if(!snapshot.hasData)
                {
                  return Center(child: CircularProgressIndicator(),);
                }

                if(snapshot.hasError) {
                  return Center(child: Text("Error fetch data"),);
                }
                final data = snapshot.data!; 

                final filterData = data.where((game) {
                  return game.title.toLowerCase().contains(_searchKeyword.toLowerCase());
                }).toList();

                if (filterData.isEmpty)
                {
                  return Center(child: Text("Game tidak ditemukan"),);
                }

                return ListView.builder(
              
                  itemCount: filterData.length,
                  itemBuilder: (context, index) {
                    final game = filterData[index]; 
                    // print("Title: ${game.title}"); 
                    // print("Description: ${game.description}");
                    return InkWell(
                      onTap: () {
                        Navigator.push(
                          context, 
                          MaterialPageRoute(
                            builder: (context) => DetailsPage(game: game)
                          )
                        );
                      }, 
                      child: CardGame(
                        game: game,
                        onLike: () {
                          likeLogic(game);
                        },
                      ),
                    );
                  } 
                );
              }
            )
          )
          ],
        ),
      ),
    );
  }
}