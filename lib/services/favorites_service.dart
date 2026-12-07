
import 'package:flutter/material.dart';
import '../models/destination_model.dart';

class FavoritesService {
  static final ValueNotifier<List<Destination>> favorites =
  ValueNotifier<List<Destination>>([]);

  static bool isFavorite(String id) {
    return favorites.value.any((item) => item.id == id);
  }

  static void toggleFavorite(Destination destination) {
    final updatedList = List<Destination>.from(favorites.value);

    if (updatedList.any((item) => item.id == destination.id)) {
      updatedList.removeWhere((item) => item.id == destination.id);
    } else {
      updatedList.add(destination);
    }

    favorites.value = updatedList;
  }

  static void removeFavorite(String id) {
    final updatedList = List<Destination>.from(favorites.value);
    updatedList.removeWhere((item) => item.id == id);
    favorites.value = updatedList;
  }
}
