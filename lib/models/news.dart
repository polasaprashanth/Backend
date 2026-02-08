class News {
  final String id;
  final String title;
  final String description;
  final String location;
  final String imageUrl;
  final bool verified;
  final bool emergency;
  final String email; // ✅ ADD THIS

  News({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.imageUrl,
    required this.verified,
    required this.emergency,
    required this.email, // ✅ ADD THIS
  });

  factory News.fromJson(Map<String, dynamic> json) {
    return News(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      location: json['location'],
      imageUrl: json['imageUrl'] ?? '',
      verified: json['verified'],
      emergency: json['emergency'] ?? false,
      email: json['email'] ?? '', // ✅ MAP FROM BACKEND
    );
  }
}
