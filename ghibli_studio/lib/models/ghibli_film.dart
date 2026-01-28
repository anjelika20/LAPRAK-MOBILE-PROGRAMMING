class GhibliFilm {
  final String title;
  final String description;
  final String director;
  final String releaseDate;
  final String image;

  GhibliFilm({
    required this.title,
    required this.description,
    required this.director,
    required this.releaseDate,
    required this.image,
  });

  factory GhibliFilm.fromJson(Map<String, dynamic> json) {
    return GhibliFilm(
      title: json['title'],
      description: json['description'],
      director: json['director'],
      releaseDate: json['release_date'],
      image: json['image'],
    );
  }
}
