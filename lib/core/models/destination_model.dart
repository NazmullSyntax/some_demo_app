// lib/core/models/destination_model.dart
class Destination {
  final String id;
  final String name;
  final String division;
  final String district;
  final String description;
  final String history;
  final String bestTimeToVisit;
  final double entryFee;
  final String openingHours;
  final List<String> images;
  final double latitude;
  final double longitude;
  final double rating;
  final int reviewCount;
  final List<String> travelTips;
  final double distance;
  final String googleMapsUrl;
  final List<String> nearbyAttractions;

  Destination({
    required this.id,
    required this.name,
    required this.division,
    required this.district,
    required this.description,
    required this.history,
    required this.bestTimeToVisit,
    required this.entryFee,
    required this.openingHours,
    required this.images,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.reviewCount,
    required this.travelTips,
    required this.distance,
    required this.googleMapsUrl,
    required this.nearbyAttractions,
  });

  factory Destination.fromMap(Map<String, dynamic> map) {
    return Destination(
      id: map['id'] ?? '',
      name: map['name'] ?? '',
      division: map['division'] ?? '',
      district: map['district'] ?? '',
      description: map['description'] ?? '',
      history: map['history'] ?? '',
      bestTimeToVisit: map['bestTimeToVisit'] ?? '',
      entryFee: (map['entryFee'] ?? 0.0).toDouble(),
      openingHours: map['openingHours'] ?? '',
      images: List<String>.from(map['images'] ?? []),
      latitude: (map['latitude'] ?? 0.0).toDouble(),
      longitude: (map['longitude'] ?? 0.0).toDouble(),
      rating: (map['rating'] ?? 0.0).toDouble(),
      reviewCount: map['reviewCount'] ?? 0,
      travelTips: List<String>.from(map['travelTips'] ?? []),
      distance: (map['distance'] ?? 0.0).toDouble(),
      googleMapsUrl: map['googleMapsUrl'] ?? '',
      nearbyAttractions: List<String>.from(map['nearbyAttractions'] ?? []),
    );
  }
}