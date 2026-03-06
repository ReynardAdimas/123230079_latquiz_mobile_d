import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data.dart'; 

class GameService {
  static Future<List<Game>> fetchGames() async {
    final response = await http.get(
      Uri.parse("https://www.freetogame.com/api/games")
    ); 
    // print(response.body);
    if (response.statusCode == 200) {
      List data = jsonDecode(response.body); 
      return data.map((json) => Game.fromJson(json)).toList();
    } 
    else 
    {
      throw Exception("Gagal fetch API");
    }
  }
}
