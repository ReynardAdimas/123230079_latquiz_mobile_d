class Movie {
  String cover; 
  String title; 
  DateTime date; 
  int likes; 
  String description; 

  Movie({
    required this.cover,
    required this.title, 
    required this.date, 
    this.likes = 0, 
    required this.description
  });
}