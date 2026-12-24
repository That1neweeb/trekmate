enum Difficulty { easy, medium, hard }

class Trek {
  String name;
  String location;
  Difficulty diff;
  String altitude;
  String imageUrl;
  Trek({
    required this.name,
    required this.location,
    required this.diff,
    required this.altitude,
    required this.imageUrl,
  });
}
