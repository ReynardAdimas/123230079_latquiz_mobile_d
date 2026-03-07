class Game {
  String cover;
  String title;
  String date;
  String publisher;
  int likes;
  String description;
  bool isLiked;

  Game({
    required this.cover,
    required this.title,
    required this.date,
    required this.publisher,
    this.likes = 0,
    required this.description,
    this.isLiked = false
  });

  factory Game.fromJson(Map<String, dynamic> json) {
    return Game(
      cover: json['thumbnail'] ?? "",
      title: json['title'] ?? "",
      date: json['release_date'] ?? "",
      publisher: json['publisher'] ?? "",
      description: json['short_description'] ?? "",
    );
  }
}