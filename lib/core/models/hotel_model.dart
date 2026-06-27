// lib/core/models/hotel_model.dart
class Hotel {
  final String id;
  final String name;
  final String address;
  final String city;
  final String description;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final double price;
  final int popularity;
  final List<String> amenities;
  final List<Room> rooms;

  Hotel({
    required this.id,
    required this.name,
    required this.address,
    required this.city,
    required this.description,
    required this.images,
    required this.rating,
    required this.reviewCount,
    required this.price,
    required this.popularity,
    required this.amenities,
    required this.rooms,
  });

  factory Hotel.fromMap(Map<String, dynamic> map) {
    return Hotel(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      address: map['address'] ?? '',
      city: map['city'] ?? '',
      description: map['description'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviewCount: map['reviewCount'] ?? 0,
      price: (map['price'] ?? 0.0).toDouble(),
      popularity: map['popularity'] ?? 0,
      amenities: List<String>.from(map['amenities'] ?? []),
      rooms: (map['rooms'] as List?)
          ?.map((room) => Room.fromMap(room))
          .toList() ??
          [],
    );
  }
}

class Room {
  final String type;
  final double price;
  final int available;
  final List<String> amenities;

  Room({
    required this.type,
    required this.price,
    required this.available,
    required this.amenities,
  });

  factory Room.fromMap(Map<String, dynamic> map) {
    return Room(
      type: map['type'] ?? '',
      price: (map['price'] ?? 0.0).toDouble(),
      available: map['available'] ?? 0,
      amenities: List<String>.from(map['amenities'] ?? []),
    );
  }
}