// lib/core/providers/destination_provider.dart
import 'package:desh_explorer/core/models/destination_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:desh_explorer/core/config/app_config.dart';

final destinationsProvider = FutureProvider<List<Destination>>((ref) async {
  final snapshot = await FirebaseFirestore.instance
      .collection(AppConfig.destinationsCollection)
      .get();
  
  return snapshot.docs.map((doc) {
    return Destination.fromMap(doc.data());
  }).toList();
});

final destinationProvider = FutureProvider.family<Destination?, String>((ref, id) async {
  final doc = await FirebaseFirestore.instance
      .collection(AppConfig.destinationsCollection)
      .doc(id)
      .get();
  
  if (doc.exists) {
    return Destination.fromMap(doc.data()!);
  }
  return null;
});