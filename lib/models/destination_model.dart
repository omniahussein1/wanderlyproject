
class Destination {
  final String id;
  final String name;
  final String country;
  final String category;
  final String image;
  final String description;
  final String bestTime;
  final String location;

  const Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.category,
    required this.image,
    required this.description,
    required this.bestTime,
    required this.location,
  });

  factory Destination.fromJson(Map<String, dynamic> json) {
    return Destination(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? '',
      country: json['country'] ?? '',
      category: json['category'] ?? '',
      image: json['image'] ?? '',
      description: json['description'] ?? '',
      bestTime: json['bestTime'] ?? '',
      location: json['location'] ?? '',
    );
  }
}
