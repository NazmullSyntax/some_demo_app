// lib/core/providers/trip_provider.dart
import 'package:desh_explorer/core/models/trip_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:desh_explorer/core/config/app_config.dart';

class TripState {
  final List<Trip> trips;
  final bool isLoading;

  TripState({this.trips = const [], this.isLoading = false});
}

class TripNotifier extends StateNotifier<TripState> {
  TripNotifier() : super(TripState()) {
    _loadTrips();
  }

  Future<void> _loadTrips() async {
    state = TripState(isLoading: true);
    try {
      await FirebaseFirestore.instance
          .collection(AppConfig.tripsCollection)
          .get();
      
      // Convert to trips (simplified)
      state = TripState(trips: [], isLoading: false);
    } catch (e) {
      state = TripState(isLoading: false);
    }
  }

  Future<void> createTrip(Trip trip) async {
    await FirebaseFirestore.instance
        .collection(AppConfig.tripsCollection)
        .doc(trip.id)
        .set({
      'id': trip.id,
      'destination': trip.destination,
      'startDate': trip.startDate,
      'endDate': trip.endDate,
      'duration': trip.duration,
      'travelers': trip.travelers,
      'budget': trip.budget,
      'transportation': trip.transportation,
      'hotel': trip.hotel,
      'totalCost': trip.totalCost,
      'createdAt': FieldValue.serverTimestamp(),
    });
    
    state = TripState(trips: [...state.trips, trip]);
  }
}

final tripProvider = StateNotifierProvider<TripNotifier, TripState>((ref) {
  return TripNotifier();
});