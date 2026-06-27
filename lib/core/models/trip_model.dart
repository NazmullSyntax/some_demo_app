// lib/core/models/trip_model.dart
class Trip {
  final String id;
  final String destination;
  final DateTime startDate;
  final DateTime endDate;
  final int duration;
  final int travelers;
  final double budget;
  final String transportation;
  final String hotel;
  final List<DayItinerary> itinerary;
  final double totalCost;

  Trip({
    required this.id,
    required this.destination,
    required this.startDate,
    required this.endDate,
    required this.duration,
    required this.travelers,
    required this.budget,
    required this.transportation,
    required this.hotel,
    required this.itinerary,
    required this.totalCost,
  });
}

class DayItinerary {
  final DateTime date;
  final List<Activity> activities;

  DayItinerary({
    required this.date,
    required this.activities,
  });
}

class Activity {
  final String time;
  final String title;
  final String description;
  final String location;

  Activity({
    required this.time,
    required this.title,
    required this.description,
    required this.location,
  });
}