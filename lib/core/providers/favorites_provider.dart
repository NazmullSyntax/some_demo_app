// lib/core/providers/favorites_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

class FavoritesNotifier extends StateNotifier<List<String>> {
  FavoritesNotifier() : super([]) {
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final box = await Hive.openBox('favorites');
    final favorites = box.get('favorites', defaultValue: <String>[]);
    state = List<String>.from(favorites);
  }

  Future<void> toggleFavorite(String id) async {
    final box = await Hive.openBox('favorites');
    if (state.contains(id)) {
      state = state.where((item) => item != id).toList();
    } else {
      state = [...state, id];
    }
    await box.put('favorites', state);
  }

  bool isFavorite(String id) {
    return state.contains(id);
  }
}

final favoritesProvider =
    StateNotifierProvider<FavoritesNotifier, List<String>>((ref) {
  return FavoritesNotifier();
});