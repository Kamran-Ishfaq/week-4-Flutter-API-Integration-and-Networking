// lib/models/user.dart
class User {
  final int id;
  final String name;
  final String username;
  final String email;
  final String phone;
  final String website;
  final String companyName;
  final String city;

  // Generate avatar from id
  String get avatarUrl => "https://i.pravatar.cc/150?img=$id";

  User({
    required this.id,
    required this.name,
    required this.username,
    required this.email,
    required this.phone,
    required this.website,
    required this.companyName,
    required this.city,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    final address = json['address'] ?? {};
    final company = json['company'] ?? {};

    return User(
      id: json['id'] ?? 0,
      name: json['name'] ?? "Unknown",
      username: json['username'] ?? "Unknown",
      email: json['email'] ?? "N/A",
      phone: json['phone'] ?? "N/A",
      website: json['website'] ?? "N/A",
      companyName: company['name'] ?? "N/A",
      city: address['city'] ?? "N/A",
    );
  }
}
