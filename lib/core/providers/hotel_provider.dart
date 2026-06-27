// lib/core/providers/hotel_provider.dart
import 'package:desh_explorer/core/models/hotel_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:desh_explorer/core/config/app_config.dart';

final hotelsProvider = FutureProvider<List<Hotel>>((ref) async {
  final snapshot = await FirebaseFirestore.instance
      .collection(AppConfig.hotelsCollection)
      .get();
  
  return snapshot.docs.map((doc) {
    return Hotel.fromMap(doc.data());
  }).toList();
});

final hotelProvider = FutureProvider.family<Hotel?, String>((ref, id) async {
  final doc = await FirebaseFirestore.instance
      .collection(AppConfig.hotelsCollection)
      .doc(id)
      .get();
  
  if (doc.exists) {
    return Hotel.fromMap(doc.data()!);
  }
  return null;
});